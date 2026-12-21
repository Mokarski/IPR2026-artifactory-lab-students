#!/usr/bin/env bash
# Задание 15. Поиск по хранилищу (AQL)
source "$(dirname "$0")/config.sh"
start_log "15-aql.log" "Задание 15. Поиск по хранилищу (AQL)"

echo "### Шаг 1. Все файлы myapp в репозитории"
echo "\$ curl -u admin:*** -X POST -H 'Content-Type: text/plain' \\"
echo "     -d 'items.find({\"repo\": \"myapp-local\", \"name\": {\"\$match\": \"myapp*\"}})' \\"
echo "     $BASE_URL/artifactory/api/search/aql"
api_get -X POST -H "Content-Type: text/plain" \
  -d 'items.find({"repo": "myapp-local", "name": {"$match": "myapp*"}})' \
  "$BASE_URL/artifactory/api/search/aql"
echo
echo

echo "### Шаг 2. Только версия 1.0.0 (условие по пути)"
echo "\$ items.find({\"repo\": \"myapp-local\", \"path\": {\"\$match\": \"myapp/1.0.0*\"}})"
api_get -X POST -H "Content-Type: text/plain" \
  -d 'items.find({"repo": "myapp-local", "path": {"$match": "myapp/1.0.0*"}})' \
  "$BASE_URL/artifactory/api/search/aql"
echo
echo
echo "РЕЗУЛЬТАТ: второй запрос возвращает ровно один файл — myapp/1.0.0/myapp-1.0.0.tar.gz."
echo "Этот AQL-запрос — в отчёт."
