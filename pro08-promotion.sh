#!/usr/bin/env bash
#
# pro08-promotion.sh — продвижение (promotion) артефакта dev -> prod
# Использование: ./pro08-promotion.sh <версия>
#   Пример:        ./pro08-promotion.sh 1.1.0
#
set -euo pipefail
cd "$(dirname "$0")"

REPO_DEV="myapp-dev"
REPO_PROD="myapp-prod"
BASE="http://localhost:8081/artifactory"
VER="${1:-}"
TAR_NAME="myapp-${VER}.tar.gz"
SRC_DIR="./task06-build-app/myapp"

echo "=== Pro 8. Promotion: продвижение артефакта между окружениями ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

# Пароль можно передать переменной PASSWORD (так делает CI),
# иначе спросим в терминале — пароль не попадёт в историю команд.
if [ -n "${PASSWORD:-}" ]; then
  ADMIN_PASS="$PASSWORD"
else
  read -r -s -p "Пароль администратора Artifactory (из задания 3): " ADMIN_PASS
  echo
fi
echo

if [ -z "$VER" ]; then
  echo "ОШИБКА: укажите версию в качестве аргумента: $0 <версия>" >&2
  exit 1
fi

URL_DEV="$BASE/$REPO_DEV/myapp/$VER/$TAR_NAME"
URL_PROD="$BASE/$REPO_PROD/myapp/$VER/$TAR_NAME"

### Шаг 1. Проверяем, что репозитории myapp-dev и myapp-prod существуют
echo "### Шаг 1. Проверяем окружения ($REPO_DEV, $REPO_PROD)"
REPO_LIST=$(curl -s -u "admin:${ADMIN_PASS}" "$BASE/api/repositories")
for R in "$REPO_DEV" "$REPO_PROD"; do
  if echo "$REPO_LIST" | grep -q "\"key\" : \"$R\""; then
    echo "  $R — есть"
  else
    echo "  $R — НЕТ. Создайте его в UI:" >&2
    echo "    Administration -> Repositories -> Add Repositories -> Local," >&2
    echo "    ключ $R, тип пакета Maven." >&2
    echo "    (REST-создание репозиториев в OSS закрыто — Pro-only.)" >&2
    exit 1
  fi
done
echo

### Шаг 2. «Сборка»: публикуем версию в myapp-dev
echo "### Шаг 2. Публикуем версию $VER в $REPO_DEV"
echo -n "$VER" > "$SRC_DIR/VERSION"
echo '$ VERSION -> '"$VER"
echo '$ '"tar -czf $TAR_NAME -C $SRC_DIR ."
tar -czf "$TAR_NAME" -C "$SRC_DIR" .
ls -l "$TAR_NAME" | awk '{print "  "$1, $5, $NF}'
LOCAL_SHA=$(sha256sum "$TAR_NAME" | awk '{print $1}')
echo "  sha256 локального файла: $LOCAL_SHA"
echo
echo '$ curl -u admin:*** -T '"$TAR_NAME $URL_DEV"
HTTP_CODE=$(curl -s -o /tmp/promo_resp.json -w '%{http_code}' \
  -u "admin:${ADMIN_PASS}" -T "$TAR_NAME" "$URL_DEV")
echo "HTTP-код: $HTTP_CODE (ожидаем 201)"
if [ "$HTTP_CODE" != "201" ]; then
  echo "РЕЗУЛЬТАТ: публикация в dev НЕ удалась (код $HTTP_CODE)." >&2
  cat /tmp/promo_resp.json >&2
  echo >&2
  exit 1
fi
echo

### Шаг 3. Промоушен: переносим артефакт из dev в prod БЕЗ пересборки
echo "### Шаг 3. Промоушен: из $REPO_DEV в $REPO_PROD (без пересборки)"
echo "  Примечание: API копирования (api/repositories/...?to=) в OSS закрыт"
echo "  (Pro-only), поэтому promotion эмулируем: скачиваем ИЗ dev и загружаем"
echo "  В prod ровно тот же файл. Содержимое не меняется — суть промоушена."
echo
echo '$ curl -u admin:*** -o '"$TAR_NAME.dev $URL_DEV"
HTTP_CODE=$(curl -s -o "$TAR_NAME.dev" -w '%{http_code}' \
  -u "admin:${ADMIN_PASS}" "$URL_DEV")
echo "HTTP-код: $HTTP_CODE (ожидаем 200)"
if [ "$HTTP_CODE" != "200" ]; then
  echo "РЕЗУЛЬТАТ: не удалось скачать артефакт из dev (код $HTTP_CODE)." >&2
  exit 1
fi
DEV_SHA=$(sha256sum "$TAR_NAME.dev" | awk '{print $1}')
echo "  скачано из dev: $DEV_SHA"
echo
echo '$ curl -u admin:*** -T '"$TAR_NAME.dev $URL_PROD"
HTTP_CODE=$(curl -s -o /tmp/promo_resp2.json -w '%{http_code}' \
  -u "admin:${ADMIN_PASS}" -T "$TAR_NAME.dev" "$URL_PROD")
echo "HTTP-код: $HTTP_CODE (ожидаем 201)"
if [ "$HTTP_CODE" != "201" ]; then
  echo "РЕЗУЛЬТАТ: загрузка в prod НЕ удалась (код $HTTP_CODE)." >&2
  cat /tmp/promo_resp2.json >&2
  echo >&2
  exit 1
fi
echo

### Шаг 4. Сверка sha256 в трёх точках
echo "### Шаг 4. Сверка sha256 в трёх точках"
echo '$ curl -u admin:*** '"$URL_PROD"
echo '  (скачиваем из prod и считаем сумму)'
HTTP_CODE=$(curl -s -o "$TAR_NAME.prod" -w '%{http_code}' \
  -u "admin:${ADMIN_PASS}" "$URL_PROD")
echo "HTTP-код: $HTTP_CODE (ожидаем 200)"
if [ "$HTTP_CODE" != "200" ]; then
  echo "РЕЗУЛЬТАТ: не удалось скачать артефакт из prod (код $HTTP_CODE)." >&2
  exit 1
fi
PROD_SHA=$(sha256sum "$TAR_NAME.prod" | awk '{print $1}')
echo
echo "  локальный файл:   $LOCAL_SHA"
echo "  артефакт в dev:   $DEV_SHA"
echo "  артефакт в prod:  $PROD_SHA"
echo
if [ "$LOCAL_SHA" = "$DEV_SHA" ] && [ "$DEV_SHA" = "$PROD_SHA" ]; then
  echo "РЕЗУЛЬТАТ: все три суммы совпадают — в prod попал ровно тот артефакт,"
  echo "что был собран и загружен в dev. Пересборки не было."
else
  echo "ОШИБКА: суммы РАЗЛИЧАЮТСЯ — артефакт изменился при переносе!" >&2
  exit 1
fi
echo
echo "Ответ на вопрос отчёта — зачем promotion без пересборки:"
echo "  одна и та же сборка проходит путь dev -> prod без изменений;"
echo "  если пересобрать в prod, туда может попасть другой бинарь (другие"
echo "  версии зависимостей, метки времени) — и окружения разойдутся."
echo
echo "Готово. В отчёт: этот лог и скриншот обоих репозиториев при необходимости."

