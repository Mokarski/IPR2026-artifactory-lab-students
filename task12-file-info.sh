#!/usr/bin/env bash
# Задание 12. Паспорт артефакта через API
source "$(dirname "$0")/config.sh"
start_log "12-file-info.log" "Задание 12. Паспорт артефакта"

echo "### Шаг 1. Информация о файле"
echo "\$ curl -u admin:*** .../api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
api_get "$BASE_URL/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
echo
echo
echo "В ответе ищем: size, createdBy (admin), created, checksums (sha1/md5/sha256), downloadUri."

echo
echo "### Шаг 3. Информация о папке (список версий)"
echo "\$ curl -u admin:*** .../api/storage/myapp-local/myapp/"
api_get "$BASE_URL/artifactory/api/storage/myapp-local/myapp/"
echo
echo
echo "В поле children должны быть обе версии: 1.0.0 и 1.0.1."
echo "РЕЗУЛЬТАТ: умеем получать паспорт любого файла и папки."
