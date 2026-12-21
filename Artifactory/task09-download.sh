#!/usr/bin/env bash
# Задание 9. Скачивание артефакта
source "$(dirname "$0")/config.sh"
start_log "09-download.log" "Задание 9. Скачивание артефакта"

mkdir -p task09-download
cd task09-download || exit 1

echo "### Шаг 2. Скачиваем"
echo "\$ curl -u admin:*** -O $BASE_URL/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
curl -s -u "admin:$PASSWORD" -O \
  "$BASE_URL/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz" || { echo "ОШИБКА скачивания"; exit 1; }

echo
echo "### Шаг 3. Проверяем"
echo "\$ ls -la myapp-1.0.0.tar.gz"
ls -la myapp-1.0.0.tar.gz || { echo "ОШИБКА: файл не скачался. Проверьте задание 7."; exit 1; }

echo
echo "### Шаг 4 (по желанию). Внутрь не распаковывая"
echo "\$ tar -tzf myapp-1.0.0.tar.gz"
tar -tzf myapp-1.0.0.tar.gz
echo
echo "РЕЗУЛЬТАТ: файл скачан тем же URL, что и загрузка (PUT -> GET)."
