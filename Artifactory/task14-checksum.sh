#!/usr/bin/env bash
# Задание 14. Честная загрузка (проверка суммы на приёме)
source "$(dirname "$0")/config.sh"
start_log "14-checksum.log" "Задание 14. Загрузка с проверкой суммы"

if [ ! -f task06-build-app/myapp-1.0.1.tar.gz ]; then
  echo "ОШИБКА: нет task06-build-app/myapp-1.0.1.tar.gz — сначала выполните задания 6 и 11."
  exit 1
fi

mkdir -p task14-checksum
cp task06-build-app/myapp-1.0.1.tar.gz task14-checksum/
cd task14-checksum || exit 1

URL="$BASE_URL/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz"

echo "### Шаг 1. Считаем сумму архива"
echo "\$ shasum -a 256 myapp-1.0.1.tar.gz"
SUM="$(sha256_of myapp-1.0.1.tar.gz)"
echo "$SUM"

echo
echo "### Шаг 3. Загрузка с ВЕРНОЙ суммой (заголовок X-Checksum-Sha256)"
echo "\$ curl -u admin:*** -T myapp-1.0.1.tar.gz -H \"X-Checksum-Sha256: <сумма>\" $URL"
code_ok="$(curl -s -o /tmp/af_ck_ok.json -w '%{http_code}' -u "admin:$PASSWORD" \
  -T myapp-1.0.1.tar.gz -H "X-Checksum-Sha256: $SUM" "$URL")"
echo "HTTP-код: $code_ok   (ожидаем 201 — файл принят)"
echo

echo "### Шаг 4. Загрузка со СЛОМАННОЙ суммой"
echo "\$ curl -u admin:*** -T myapp-1.0.1.tar.gz -H \"X-Checksum-Sha256: 0000\" $URL"
code_bad="$(curl -s -o /tmp/af_ck_bad.json -w '%{http_code}' -u "admin:$PASSWORD" \
  -T myapp-1.0.1.tar.gz -H "X-Checksum-Sha256: 0000" "$URL")"
echo "HTTP-код: $code_bad   (ожидаем 409 — несовпадение контрольной суммы)"
echo
cat /tmp/af_ck_bad.json
echo
echo

echo "### Проверяем: в хранилище лежит файл с ХОРОШЕЙ суммой"
echo "\$ curl -u admin:*** .../api/storage/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz | grep sha256"
stored="$(api_get "$BASE_URL/artifactory/api/storage/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz" | extract_sha256)"
echo "На сервере: $stored"
if [ "$stored" = "$SUM" ]; then
  echo "РЕЗУЛЬТАТ: на сервере именно исходная сумма — битый файл не принят."
else
  echo "ПРОБЛЕМА: сумма на сервере не совпала с исходной."
  exit 1
fi
echo
if [ "$code_ok" = "201" ] && [ "$code_bad" = "409" ]; then
  echo "ИТОГ: верная сумма -> 201, неверная -> 409. Так CI ловит файлы, побившиеся при передаче."
else
  echo "ВНИМАНИЕ: коды отличаются от ожидаемых (201 и 409). Проверьте шаги выше."
fi
