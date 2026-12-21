#!/usr/bin/env bash
# Задание 4. Создание репозитория myapp-local в интерфейсе (ручной шаг + автопроверка)
source "$(dirname "$0")/config.sh"
start_log "04-repo-ui.log" "Задание 4. Создание репозитория в интерфейсе"

cat <<'MANUAL'
Репозиторий создаётся мышкой в интерфейсе (в бесплатной версии API на это запрещён):

  1. http://localhost:8082 -> шестерёнка (Administration) -> Repositories
  2. Add Repositories -> Local Repository
  3. Тип пакетов: Generic
  4. Repository Key: myapp-local
  5. Save & Finish

Сделайте скриншот списка репозиториев — в отчёт (report/04-repo-ui.png).

MANUAL

echo "### Автопроверка: репозиторий появился?"
echo "\$ curl -u admin:*** $BASE_URL/artifactory/api/repositories"
curl -s -u "admin:$PASSWORD" "$BASE_URL/artifactory/api/repositories" > /tmp/af_repos.json
cat /tmp/af_repos.json
echo
echo
if grep -q '"myapp-local"' /tmp/af_repos.json; then
  echo "РЕЗУЛЬТАТ: myapp-local найден в списке репозиториев."
else
  echo "ПРОБЛЕМА: myapp-local в списке нет. Выполните шаги выше и запустите скрипт ещё раз."
  exit 1
fi
