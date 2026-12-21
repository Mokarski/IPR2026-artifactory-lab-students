#!/usr/bin/env bash
# Задание 13. Конвейер: достаём только sha256
source "$(dirname "$0")/config.sh"
start_log "13-pipe.log" "Задание 13. Конвейер: достаём sha256"

echo "### Шаг 3. Как это работает"
echo "  curl -s -u admin:*** .../api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \\"
echo "    | grep \"sha256\" | cut -d'\"' -f4 | sort -u"
echo
echo "  curl  — получает JSON;"
echo "  grep \"sha256\" — оставляет строки с нужным полем;"
echo "  cut -d'\"' -f4 — режет по кавычкам и берёт 4-й кусок — само значение;"
echo "  sort -u — убирает дубль (поле sha256 встречается в checksums и originalChecksums)."
echo

echo "### Запуск конвейера"
api_get "$BASE_URL/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz" \
  | grep "sha256" | cut -d'"' -f4 | sort -u

echo
echo "РЕЗУЛЬТАТ: на экране только значение sha256, без JSON."
echo "Примечание: в настоящих проектах JSON разбирают утилитой jq:"
echo "  curl -s ... | jq -r .checksums.sha256"
