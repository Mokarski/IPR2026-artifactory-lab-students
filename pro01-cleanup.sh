#!/usr/bin/env bash
# Pro 1. Retention: чистка старых версий
# Оставляем KEEP последних версий myapp, остальные удаляем (метод DELETE).
# Подсказка курса: количество удаляемых строк считается через $((total - KEEP)),
# т.к. "head -n -2" не работает на macOS.
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro01-cleanup.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

BASE="http://localhost:8081/artifactory"
KEEP=2

echo "=== Pro 1. Retention: чистка старых версий ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

read -rsp "Пароль администратора Artifactory (из задания 3): " ART_PASSWORD; echo

list_versions() {
  curl -s -u "admin:$ART_PASSWORD" "$BASE/api/storage/myapp-local/myapp/" \
    | grep '"uri"' | cut -d'"' -f4 \
    | tr -d '/' | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | sort -V
}

echo "### Шаг 1. Текущий список версий (перед чисткой)"
VERSIONS=$(list_versions)
TOTAL=$(echo "$VERSIONS" | grep -c .)
echo "$VERSIONS" | sed 's/^/  /'
echo "Всего версий вида X.Y.Z: $TOTAL"

if [ "$TOTAL" -le "$KEEP" ]; then
  echo
  echo "РЕЗУЛЬТАТ: версий не больше $KEEP — удалять нечего."
  echo "Опубликуйте версии 1.0.0-1.0.4 (README pro01) и запустите скрипт снова."
  exit 0
fi

KEEP_EXPECT=$(echo "$VERSIONS" | tail -n "$KEEP")
OLD=$(echo "$VERSIONS" | head -n $((TOTAL - KEEP)))

echo
echo "### Шаг 2. Удаляем все версии, кроме последних $KEEP (пропуск 1 - пароль, пропуск 2 - метод DELETE)"
for v in $OLD; do
  CODE=$(curl -s -o /dev/null -w '%{http_code}' -u "admin:$ART_PASSWORD" \
    -X DELETE "$BASE/myapp-local/myapp/$v/")
  echo "  DELETE myapp/$v/ -> HTTP $CODE"
done

echo
echo "### Шаг 3. Проверка: что осталось в myapp-local/myapp/"
curl -s -u "admin:$ART_PASSWORD" "$BASE/api/storage/myapp-local/myapp/" | grep '"uri"' | cut -d'"' -f4 | sed 's/^/  /'

LEFT=$(list_versions)
echo
if [ "$LEFT" == "$KEEP_EXPECT" ]; then
  echo "РЕЗУЛЬТАТ: остались только последние $KEEP версий:"
  echo "$LEFT" | sed 's/^/  /'
else
  echo "ВНИМАНИЕ: список после чистки не совпал с ожидаемым."
  echo "Ожидались:  $KEEP_EXPECT"
  echo "Остались:   $LEFT"
fi

echo
echo "Проверочная команда из README:"
echo "  curl -s -u admin:*** $BASE/api/storage/myapp-local/myapp/ | grep uri"
echo
echo "В отчёт: этот лог и скриншот при необходимости."
