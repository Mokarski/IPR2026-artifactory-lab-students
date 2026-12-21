#!/usr/bin/env bash
#
# pro02-publish.sh — публикация артефакта в Artifactory
# Использование: ./pro02-publish.sh <версия>
#   Пример:        ./pro02-publish.sh 1.0.6
#   Неверный пароль (для теста): PASSWORD=неверный ./pro02-publish.sh 1.0.6
#
set -euo pipefail
cd "$(dirname "$0")"

REPO="myapp-local"
BASE="http://localhost:8081/artifactory"
VER="${1:-}"

echo "=== Pro 2. publish.sh — скрипт публикации ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

# Пропуск 1: пароль можно передать переменной PASSWORD (так делает CI),
# иначе спросим в терминале — пароль не попадёт в историю команд.
if [ -n "${PASSWORD:-}" ]; then
  ADMIN_PASS="$PASSWORD"
else
  read -r -s -p "Пароль администратора Artifactory (из задания 3): " ADMIN_PASS
  echo
fi
echo

if [ -z "$VER" ]; then
  echo "ОШИБКА: укажите версию в качестве аргумента: $0 <версия>" >&2
  exit 1
fi

SRC_DIR="./task06-build-app/myapp"
TAR_NAME="myapp-${VER}.tar.gz"
URL="$BASE/$REPO/myapp/$VER/$TAR_NAME"

### Шаг 1. Упаковка (команда упаковки из задания 6)
echo "### Шаг 1. Упаковка (пропуск 2 — команда упаковки из задания 6)"
# Перед упаковкой записываем номер версии в VERSION — архив сам расскажет,
# какая у него версия (это проверяет pro03 после распаковки).
echo -n "$VER" > "$SRC_DIR/VERSION"
echo '$ VERSION -> '"$VER"
echo '$ '"tar -czf $TAR_NAME -C $SRC_DIR ."
tar -czf "$TAR_NAME" -C "$SRC_DIR" .
ls -l "$TAR_NAME" | awk '{print "  "$1, $5, $NF}'
echo

### Шаг 2. Публикация
echo "### Шаг 2. Публикация"
echo '$ curl -u admin:*** -T '"$TAR_NAME $URL"
HTTP_CODE=$(curl -s -o /tmp/publish_resp.json -w '%{http_code}' \
  -u "admin:${ADMIN_PASS}" \
  -T "$TAR_NAME" \
  "$URL")
echo "HTTP-код: $HTTP_CODE"
echo

if [ "$HTTP_CODE" != "201" ]; then
  echo "РЕЗУЛЬТАТ: публикация НЕ удалась (код $HTTP_CODE вместо 201)." >&2
  echo "Ответ сервера:" >&2
  cat /tmp/publish_resp.json >&2
  echo >&2
  exit 1
fi

# Показываем ответ сервера: repo, path, size
grep -E '"(repo|path|size)"' /tmp/publish_resp.json | sed 's/^/    /'
echo
echo "РЕЗУЛЬТАТ: опубликовано $REPO/myapp/$VER/$TAR_NAME"
echo

### Шаг 3 (бонус). Проверка целостности: sha256 локального файла и на сервере
echo "### Шаг 3 (бонус). Доказываем, что артефакт доехал целым"
LOCAL_SHA=$(sha256sum "$TAR_NAME" | awk '{print $1}')
SERVER_SHA=$(curl -s -u "admin:${ADMIN_PASS}" \
  "$BASE/api/storage/$REPO/myapp/$VER/$TAR_NAME?properties=none" \
  | grep -oP '"checksums"\s*:\s*\{\s*"sha256"\s*:\s*"\K[a-f0-9]{64}' || true)

# Если API не отдал checksums — скачиваем файл обратно и считаем сумму по нему
if [ -z "$SERVER_SHA" ]; then
  curl -s -u "admin:${ADMIN_PASS}" -o /tmp/check_download.tar.gz "$URL"
  SERVER_SHA=$(sha256sum /tmp/check_download.tar.gz | awk '{print $1}')
fi

echo "  локально:  $LOCAL_SHA"
echo "  на сервере: $SERVER_SHA"

if [ "$LOCAL_SHA" = "$SERVER_SHA" ]; then
  echo "Целостность подтверждена."
else
  echo "ОШИБКА: суммы sha256 РАЗЛИЧАЮТСЯ — артефакт повреждён!" >&2
  exit 1
fi
echo
echo "Готово. В отчёт: этот скрипт и вывод успешного запуска."

