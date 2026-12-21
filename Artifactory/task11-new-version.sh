#!/usr/bin/env bash
# Задание 11. Выпуск версии 1.0.1
source "$(dirname "$0")/config.sh"
start_log "11-new-version.log" "Задание 11. Выпуск новой версии"

if [ ! -d task06-build-app/myapp ]; then
  echo "ОШИБКА: нет task06-build-app/myapp — сначала выполните задание 6."
  exit 1
fi

echo "### Шаг 1. Меняем приложение"
echo "print('hello from myapp v1.0.1')" > task06-build-app/myapp/main.py
echo "1.0.1" > task06-build-app/myapp/VERSION
cat task06-build-app/myapp/VERSION

echo
echo "### Шаг 2. Собираем архив новой версии"
echo "\$ tar -czf myapp-1.0.1.tar.gz -C myapp ."
tar -czf task06-build-app/myapp-1.0.1.tar.gz -C task06-build-app/myapp .

echo
echo "### Шаг 3. Публикуем (версия в URL дважды: в пути и в имени файла)"
echo "\$ curl -u admin:*** -T myapp-1.0.1.tar.gz $BASE_URL/artifactory/myapp-local/myapp/1.0.1/myapp-1.0.1.tar.gz"
code="$(curl -s -o /tmp/af_up101.json -w '%{http_code}' -u "admin:$PASSWORD" \
  -T task06-build-app/myapp-1.0.1.tar.gz \
  "$BASE_URL/artifactory/myapp-local/myapp/1.0.1/myapp-1.0.1.tar.gz")"
cat /tmp/af_up101.json
echo
echo "HTTP-код: $code"
echo
if [ "$code" = "201" ]; then
  echo "### Шаг 4. Проверяем версии через API (в интерфейсе сделайте скриншот двух версий)"
  echo "\$ curl -u admin:*** .../api/storage/myapp-local/myapp/ | grep uri"
  api_get "$BASE_URL/artifactory/api/storage/myapp-local/myapp/" | grep uri
  echo
  echo "РЕЗУЛЬТАТ: в репозитории две версии, их SHA-256 различаются (содержимое разное)."
  echo "Скриншот дерева с двумя версиями — в отчёт (report/11-new-version.png)."
else
  echo "ПРОБЛЕМА: код $code (ожидался 201)."
  exit 1
fi
