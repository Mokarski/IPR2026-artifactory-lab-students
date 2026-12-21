#!/usr/bin/env bash
# Pro 4. Права доступа: пользователь developer может публиковать, но не удалять.
# Подготовка (делается В UI, см. README pro04):
#   1. Administration -> User Management -> Users -> New User: developer
#   2. Permissions -> New Permission: myapp-dev, репозиторий myapp-local,
#      пользователю developer дать Read и Deploy/Cache (Delete/Overwrite НЕ давать)
# Скрипт проверяет: загрузка -> 201, удаление под developer -> 403,
# затем убирает тестовый файл под admin.
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro04-permissions.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

BASE="http://localhost:8081/artifactory"

echo "=== Pro 4. Права доступа ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

read -rsp "Пароль администратора Artifactory (из задания 3): " ART_PASSWORD; echo
read -rsp "Пароль пользователя developer: " DEV_PASSWORD; echo

echo "test upload $(date '+%Y-%m-%d %H:%M:%S')" > test.txt

echo
echo "### Шаг 3. Загрузка под developer (ожидаем 201)"
echo "\$ curl -u developer:*** -T test.txt $BASE/myapp-local/developer-test/test.txt"
CODE1=$(curl -s -o /dev/null -w '%{http_code}' -u "developer:$DEV_PASSWORD" \
  -T test.txt "$BASE/myapp-local/developer-test/test.txt")
echo "HTTP-код: $CODE1 (ожидаем 201)"

echo
echo "### Шаг 4. Удаление под developer (ожидаем 403)"
echo "\$ curl -u developer:*** -X DELETE $BASE/myapp-local/developer-test/test.txt"
CODE2=$(curl -s -o /dev/null -w '%{http_code}' -u "developer:$DEV_PASSWORD" \
  -X DELETE "$BASE/myapp-local/developer-test/test.txt")
echo "HTTP-код: $CODE2 (ожидаем 403)"

echo
echo "### Шаг 5. Уборка: удаляем developer-test под admin"
CODE3=$(curl -s -o /dev/null -w '%{http_code}' -u "admin:$ART_PASSWORD" \
  -X DELETE "$BASE/myapp-local/developer-test/")
echo "HTTP-код: $CODE3"
rm -f test.txt

echo
if [ "$CODE1" == "201" ] && [ "$CODE2" == "403" ]; then
  echo "РЕЗУЛЬТАТ: загрузка — $CODE1, удаление — $CODE2. Ограничение прав работает."
else
  echo "ВНИМАНИЕ: полученные коды ($CODE1/$CODE2) отличаются от ожидаемых (201/403)."
  echo "Проверьте: создан ли пользователь developer и permission myapp-dev в UI (README pro04)."
fi
echo
echo "Ответ на вопрос отчёта — почему CI-пользователю не дают право удалять:"
echo "  принцип наименьших привилегий. CI должен только добавлять артефакты;"
echo "  право удалять дает возможность затереть или испортить уже опубликованные"
echo "  версии (случайно или через компрометацию учётки). Удаляет человек/admin."
echo
echo "В отчёт: оба кода (201 и 403) — они в этом логе выше."
