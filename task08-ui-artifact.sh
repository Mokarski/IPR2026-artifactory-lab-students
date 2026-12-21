#!/usr/bin/env bash
# Задание 8. Артефакт в интерфейсе (скриншот руками) + сверка checksum через API
source "$(dirname "$0")/config.sh"
start_log "08-ui-artifact.log" "Задание 8. Артефакт в интерфейсе"

cat <<'MANUAL'
Ручные шаги в браузере (http://localhost:8082):

  1. Application (иконка кубика) -> Artifactory -> Artifacts
  2. Раскройте дерево: myapp-local -> myapp -> 1.0.0 -> myapp-1.0.0.tar.gz
  3. Кликните на файл: справа панель с размером, автором загрузки (admin) и вкладкой Checksums.

Сделайте скриншот панели файла с контрольными суммами — в отчёт (report/08-ui-artifact.png).

MANUAL

echo "### Сверка: checksum, который хранит Artifactory"
echo "\$ curl -u admin:*** $BASE_URL/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
info="$(api_get "$BASE_URL/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz")"
echo "$info"
echo
sha="$(echo "$info" | extract_sha256)"
echo "SHA-256 из API: $sha"
echo "Сравните его с суммой на вкладке Checksums в интерфейсе — должны совпадать посимвольно."
