#!/usr/bin/env bash
# =====================================================================
# Общая настройка для всех заданий лабораторной (task01..task15).
# Подключается каждым скриптом: source "$(dirname "$0")/config.sh"
#
# Пароль администратора берётся из переменной окружения ART_PASSWORD.
# Если она не задана — скрипт спросит пароль и не покажет его на экране.
#   Windows (Git Bash):  export ART_PASSWORD='ВашПароль'
#   Linux/macOS:         export ART_PASSWORD='ВашПароль'
# =====================================================================

set -u

BASE_URL="${ARTIFACTORY_URL:-http://localhost:8081}"   # API Artifactory
UI_URL="${ARTIFACTORY_UI_URL:-http://localhost:8082}"  # роутер/UI

# --- находим корень репозитория (там лежит docker-compose.yml) ---
_lab_find_root() {
  local d
  d="$(cd "$(dirname "${BASH_SOURCE[1]}")" && pwd)"
  while [ "$d" != "/" ]; do
    if [ -f "$d/docker-compose.yml" ]; then echo "$d"; return; fi
    d="$(dirname "$d")"
  done
  echo "$PWD"
}
REPO_ROOT="$(_lab_find_root)"
cd "$REPO_ROOT" || exit 1

REPORT_DIR="report"          # сюда складываются доказательства для отчёта
mkdir -p "$REPORT_DIR"

if [ -z "${ART_PASSWORD:-}" ]; then
  echo -n "Пароль администратора Artifactory (из задания 3): "
  read -rs ART_PASSWORD
  echo
fi
PASSWORD="$ART_PASSWORD"

# --- утилита sha256 (Git Bash/Linux/macOS) ---
if command -v sha256sum >/dev/null 2>&1; then
  sha256_of() { sha256sum "$@" | awk '{print $1}'; }
else
  sha256_of() { shasum -a 256 "$@" | awk '{print $1}'; }
fi

# --- GET/PUT-обёртки над curl с авторизацией (пароль не попадает в лог) ---
api_get()  { curl -s -u "admin:$PASSWORD" "$@"; }
api_put()  { curl -s -u "admin:$PASSWORD" "$@"; }

# --- надёжное извлечение sha256 из любого JSON (в одну строку или красиво) ---
extract_sha256() {
  grep -oE '"sha256"[[:space:]]*:[[:space:]]*"[a-f0-9]{64}"' | head -1 | grep -oE '[a-f0-9]{64}'
}

# --- все дальнейшие выводы скрипта дублируются в $LOG ---
start_log() {
  LOG="$REPORT_DIR/$1"
  : > "$LOG"
  exec > >(tee -a "$LOG") 2>&1
  echo "=== $2 ==="
  echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
  echo "Хост: $BASE_URL"
  echo
}
