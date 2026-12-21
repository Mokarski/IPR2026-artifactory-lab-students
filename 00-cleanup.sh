#!/usr/bin/env bash
# =====================================================================
# 00-cleanup.sh — полная очистка виртуальной машины от старых лабораторных
# Удаляет: контейнеры Artifactory/Postgres, их тома (данные!), сети,
# образы JFrog. Перед удалением спрашивает подтверждение (или флаг --yes).
# Всё, что делает скрипт, пишется в report/00-cleanup.log.
# Запуск: bash 00-cleanup.sh [--yes]
# =====================================================================
set -u

ASSUME_YES=0
[ "${1:-}" = "--yes" ] && ASSUME_YES=1

# ---------- утилиты ----------
log()  { echo -e "$1" | tee -a "$LOG"; }
warn() { log "⚠  $1"; }
ok()   { log "✔  $1"; }
step() { log ""; log "=== $1 ==="; }

confirm() {
    [ "$ASSUME_YES" = "1" ] && return 0
    local ans
    read -r -p "$1 [y/N]: " ans
    [[ "$ans" =~ ^[Yy]$ ]]
}

# Если Bash старый и echo -e работает криво — не критично.

# ---------- корень репозитория и лог ----------
ROOT="${ROOT_DIR:-}"
if [ -z "$ROOT" ]; then
    ROOT="$(pwd)"
    while [ "$ROOT" != "/" ]; do
        [ -f "$ROOT/docker-compose.yml" ] && break
        ROOT="$(dirname "$ROOT")"
    done
    [ -f "$ROOT/docker-compose.yml" ] || ROOT="$(pwd)"
fi
mkdir -p "$ROOT/report"
LOG="$ROOT/report/00-cleanup.log"
: > "$LOG"

log "Очистка стенда Artifactory — $(date '+%Y-%m-%d %H:%M:%S')"
log "Корень репозитория: $ROOT"

# ---------- проверка docker ----------
step "Шаг 1. Проверка Docker"
if ! docker version >/dev/null 2>&1; then
    warn "Docker недоступен — запустите Docker Desktop / демон и повторите."
    exit 1
fi
ok "Docker работает: $(docker version --format '{{.Server.Version}}' 2>/dev/null || echo 'n/a')"

# ---------- шаг 2: compose down текущего проекта ----------
step "Шаг 2. Остановка проекта из docker-compose.yml"
if [ -f "$ROOT/docker-compose.yml" ]; then
    (cd "$ROOT" && docker compose down -v --remove-orphans 2>&1 | tee -a "$LOG")
    ok "Compose-проект остановлен, тома удалены."
else
    warn "docker-compose.yml не найден в $ROOT — пропускаю."
fi

# ---------- шаг 3: застрявшие контейнеры старых лаб ----------
step "Шаг 3. Поиск старых контейнеров Artifactory/JFrog"
STRAY=$(docker ps -aq \
        --filter "name=artifactory" \
        --filter "name=jfrog" \
        --filter "name=postgres" 2>/dev/null)
# один и тот же контейнер может попасть под несколько фильтров — уникализируем
STRAY=$(echo "$STRAY" | sort -u | grep -v '^$' || true)
if [ -n "$STRAY" ]; then
    docker ps -a --format '{{.ID}}  {{.Names}}  {{.Status}}' --filter "id=$STRAY" 2>/dev/null | tee -a "$LOG"
    if confirm "Удалить перечисленные контейнеры (вместе с их данными)?"; then
        for c in $STRAY; do docker rm -f "$c" 2>&1 | tee -a "$LOG"; done
        ok "Контейнеры удалены."
    else
        warn "Пропущено по отказу пользователя."
    fi
else
    ok "Старых контейнеров по именам artifactory/jfrog не найдено."
fi

# ---------- шаг 4: тома ----------
step "Шаг 4. Поиск и удаление томов с данными"
VOLS=$(docker volume ls -q 2>/dev/null | grep -iE 'artifactory|jfrog' || true)
if [ -n "$VOLS" ]; then
    echo "$VOLS" | tee -a "$LOG"
    if confirm "Удалить эти тома? (ВНИМАНИЕ: репозитории и настройки Artifactory будут потеряны)"; then
        for v in $VOLS; do docker volume rm "$v" 2>&1 | tee -a "$LOG"; done
        ok "Тома удалены."
    else
        warn "Тома оставлены — старые данные сохранены."
    fi
else
    ok "Томов artifactory/jfrog не найдено."
fi

# ---------- шаг 5: сети ----------
step "Шаг 5. Очистка сетей лаборатории"
NETS=$(docker network ls --format '{{.Name}}' 2>/dev/null | grep -iE 'artifactory|jfrog|lab' || true)
if [ -n "$NETS" ]; then
    echo "$NETS" | tee -a "$LOG"
    for n in $NETS; do docker network rm "$n" 2>&1 | tee -a "$LOG"; done
    ok "Сети удалены (если использовались — автоматически пересоздадутся)."
else
    ok "Профильных сетей не найдено."
fi
docker network prune -f >/dev/null 2>&1 && ok "Висячие сети удалены."

# ---------- шаг 6: образы ----------
step "Шаг 6. Образы JFrog"
IMAGES=$(docker images --format '{{.Repository}}:{{.Tag}}' 2>/dev/null | grep -iE 'artifactory|jfrog' || true)
if [ -n "$IMAGES" ]; then
    docker images --format '{{.Repository}}:{{.Tag}}  {{.Size}}' | grep -iE 'artifactory|jfrog' | tee -a "$LOG"
    if confirm "Удалить перечисленные образы?"; then
        for img in $IMAGES; do docker rmi -f "$img" 2>&1 | tee -a "$LOG"; done
        ok "Образы удалены."
    else
        warn "Образы оставлены."
    fi
else
    ok "Образов artifactory/jfrog не найдено."
fi
warn "Образ postgres (~200–300 МБ) не трогаю: под него может быть завязано что-то ещё."
warn "Если нужен — удалите вручную: docker rmi postgres:<версия>"

# ---------- шаг 7: занятые порты ----------
step "Шаг 7. Проверка портов 8082 и 8081"
PORT_FREE=1
for p in 8082 8081; do
    if command -v ss >/dev/null 2>&1; then
        LINE=$(ss -ltnp 2>/dev/null | grep ":$p " || true)
    else
        LINE=$(netstat -ltnp 2>/dev/null | grep ":$p " || true)
    fi
    if [ -n "$LINE" ]; then
        PORT_FREE=0
        warn "Порт $p занят:"
        echo "$LINE" | tee -a "$LOG"
    else
        ok "Порт $p свободен."
    fi
done
if [ "$PORT_FREE" = "0" ]; then
    warn "Занятые порты чаще всего держит убитый наполовину контейнер —"
    warn "после шагов 2–3 они освобождаются. Если нет: перезагрузите ВМ."
fi

# ---------- шаг 8: итог ----------
step "Шаг 8. Итоговое состояние"
docker ps -a --format 'table {{.Names}}\t{{.Status}}\t{{.Image}}' 2>&1 | tee -a "$LOG"
docker volume ls 2>&1 | tee -a "$LOG"
docker system df 2>&1 | tee -a "$LOG"

log ""
log "Очистка завершена. Теперь можно запускать: bash task01-run.sh"
log "Лог сохранён: $LOG"
