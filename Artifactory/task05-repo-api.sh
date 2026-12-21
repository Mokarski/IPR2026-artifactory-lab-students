#!/usr/bin/env bash
# Задание 5. Список репозиториев через API
source "$(dirname "$0")/config.sh"
start_log "05-repo-api.log" "Задание 5. Список репозиториев через API"

echo "### Шаг 1. Запрос"
echo "\$ curl -u admin:*** $BASE_URL/artifactory/api/repositories"
curl -s -u "admin:$PASSWORD" "$BASE_URL/artifactory/api/repositories" | tee /tmp/af_repos.json
echo
echo

echo "### Шаг 2. Разбор ответа"
if grep -q '"myapp-local"' /tmp/af_repos.json; then
  echo "В списке есть блок с \"key\" : \"myapp-local\" — репозиторий создан."
else
  echo "ПРОБЛЕМА: myapp-local не найден. Вернитесь к заданию 4."
  exit 1
fi

echo
echo "### Шаг 3 (справка). Создание репозитория через API"
echo "Команда вида:"
echo "  curl -u admin:*** -X PUT -H 'Content-Type: application/json' \\"
echo "       -d '{\"rclass\":\"local\",\"packageType\":\"generic\"}' \\"
echo "       $BASE_URL/artifactory/api/repositories/test-api-local"
echo "Ответ в бесплатной версии: 'This REST API is available only in Artifactory Pro' — это НЕ ошибка."
