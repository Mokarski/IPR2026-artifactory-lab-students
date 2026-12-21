#!/usr/bin/env bash
# Задание 7. Публикация артефакта (upload)
source "$(dirname "$0")/config.sh"
start_log "07-upload.log" "Задание 7. Публикация артефакта"

if [ ! -f task06-build-app/myapp-1.0.0.tar.gz ]; then
  echo "ОШИБКА: нет task06-build-app/myapp-1.0.0.tar.gz — сначала выполните задание 6."
  exit 1
fi

echo "### Шаг 1. Копируем архив из задания 6"
mkdir -p task07-upload
cp task06-build-app/myapp-1.0.0.tar.gz task07-upload/
ls -la task07-upload/

echo
echo "### Шаг 2-3. Загрузка в myapp-local/myapp/1.0.0/"
echo "\$ curl -u admin:*** -T myapp-1.0.0.tar.gz $BASE_URL/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
resp="$(curl -s -w '\nHTTP_CODE:%{http_code}' -u "admin:$PASSWORD" \
  -T task07-upload/myapp-1.0.0.tar.gz \
  "$BASE_URL/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz")"
echo "$resp" > /tmp/af_upload.json
echo "$resp"
echo
echo

code="$(echo "$resp" | tail -1 | sed 's/HTTP_CODE://')"
if [ "$code" = "201" ]; then
  echo "РЕЗУЛЬТАТ: артефакт опубликован (код 201). Artifactory посчитал контрольные суммы при загрузке (см. JSON выше)."
else
  echo "ПРОБЛЕМА: код $code (ожидался 201)."
  echo "  401 — неверный пароль;  404 — репозиторий не создан (задание 4)."
  exit 1
fi
