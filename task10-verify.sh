#!/usr/bin/env bash
# Задание 10. Проверка целостности (sha256) + эксперимент с подменой
source "$(dirname "$0")/config.sh"
start_log "10-verify.log" "Задание 10. Проверка целостности (sha256)"

FILE="task09-download/myapp-1.0.0.tar.gz"
if [ ! -f "$FILE" ]; then
  echo "ОШИБКА: нет $FILE — сначала выполните задание 9."
  exit 1
fi

echo "### Шаг 1. Сумма скачанного файла"
echo "\$ shasum -a 256 myapp-1.0.0.tar.gz"
local_sum="$(sha256_of "$FILE")"
echo "$local_sum  myapp-1.0.0.tar.gz"

echo
echo "### Шаг 2. Сумма, которую хранит Artifactory"
echo "\$ curl -u admin:*** .../api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz | grep sha256"
info="$(api_get "$BASE_URL/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz")"
echo "$info" | grep sha256
server_sum="$(echo "$info" | extract_sha256)"

echo
echo "### Сравнение"
echo "Локально  : $local_sum"
echo "На сервере: $server_sum"
if [ "$local_sum" = "$server_sum" ]; then
  echo "РЕЗУЛЬТАТ: суммы совпали посимвольно — файл доехал целым."
else
  echo "ПРОБЛЕМА: суммы РАЗЛИЧАЮТСЯ. Скачайте файл заново (задание 9) и повторите."
  exit 1
fi

echo
echo "### Шаг 3 (эксперимент). Подменяем файл и считаем снова"
echo "\$ echo 'кусок мусора' >> myapp-1.0.0.tar.gz && shasum -a 256 myapp-1.0.0.tar.gz"
echo "кусок мусора" >> "$FILE"
tampered_sum="$(sha256_of "$FILE")"
echo "$tampered_sum  myapp-1.0.0.tar.gz"
if [ "$tampered_sum" != "$server_sum" ]; then
  echo "Сумма изменилась — подмена обнаружена. Целостность работает."
else
  echo "НЕОЖИДАННО: сумма не изменилась?!"
fi

echo
echo "### Восстановление: удаляем испорченный файл и качаем заново"
rm -f "$FILE"
mkdir -p task09-download
curl -s -u "admin:$PASSWORD" -o "$FILE" \
  "$BASE_URL/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
echo "Проверка после восстановления:"
restored_sum="$(sha256_of "$FILE")"
echo "$restored_sum  myapp-1.0.0.tar.gz"
[ "$restored_sum" = "$server_sum" ] && echo "ОК: снова совпадает с суммой на сервере." || echo "ПРОБЛЕМА: не совпало после повторного скачивания."
