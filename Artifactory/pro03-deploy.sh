#!/usr/bin/env bash
# Pro 3. deploy.sh — скрипт деплоя последней версии.
# Сервер сам спрашивает у Artifactory "что сейчас последнее" и разворачивает это.
# Пропуски: 1) как взять последнюю строку отсортированного списка (tail);
#           2) команда распаковки архива (tar -xzf, флаг x).
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro03-deploy.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

BASE="http://localhost:8081/artifactory"

echo "=== Pro 3. deploy.sh — деплой последней версии ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

read -rsp "Пароль администратора Artifactory (из задания 3): " ART_PASSWORD; echo

echo "### Шаг 1. Спрашиваем у хранилища список версий"
VERSIONS=$(curl -s -u "admin:$ART_PASSWORD" "$BASE/api/storage/myapp-local/myapp/" \
  | grep '"uri"' | cut -d'"' -f4 \
  | tr -d '/' | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | sort -V)
if [ -z "$VERSIONS" ]; then
  echo "ОШИБКА: в myapp-local/myapp нет ни одной версии вида X.Y.Z."
  exit 1
fi
echo "$VERSIONS" | sed 's/^/  /'

# Пропуск 1: последняя строка отсортированного списка
LAST=$(echo "$VERSIONS" | tail -n 1)
echo
echo "Последняя версия: $LAST"

echo
echo "### Шаг 2. Скачиваем архив последней версии"
echo "\$ curl -s -u admin:*** -o myapp-$LAST.tar.gz $BASE/myapp-local/myapp/$LAST/myapp-$LAST.tar.gz"
CODE=$(curl -s -o "myapp-$LAST.tar.gz" -w '%{http_code}' -u "admin:$ART_PASSWORD" \
  "$BASE/myapp-local/myapp/$LAST/myapp-$LAST.tar.gz")
echo "HTTP-код: $CODE"
if [ "$CODE" != "200" ]; then
  echo "ОШИБКА: не удалось скачать архив."
  exit 1
fi

echo
echo "### Шаг 3. Распаковка в deploy/ (пропуск 2 — флаг распаковки x)"
rm -rf deploy
mkdir -p deploy
echo "\$ tar -xzf myapp-$LAST.tar.gz -C deploy"
tar -xzf "myapp-$LAST.tar.gz" -C deploy
echo "Содержимое deploy/:"
ls -la deploy | sed 's/^/  /'
DEPLOYED=$(cat deploy/VERSION)
echo
echo "РЕЗУЛЬТАТ: развернута версия $LAST, содержимое deploy/VERSION: $DEPLOYED"
echo
echo "Проверка связки: опубликуйте новую версию скриптом из pro02 и запустите ./pro03-deploy.sh снова."
echo "В отчёт: этот лог и вывод двух запусков подряд (до и после публикации новой версии)."
