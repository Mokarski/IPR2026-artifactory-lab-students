#!/usr/bin/env bash
# Pro 2. publish.sh — настоящий скрипт публикации (задания 6-14 в одном файле).
# Использование: ./pro02-publish.sh 1.1.0
# Пропуски: 1) пароль; 2) команда упаковки; 3) код успешной загрузки (201).
# Проверка на честность: запустите с испорченным паролем —
#   PASSWORD=неверный ./pro02-publish.sh 1.1.0
# скрипт обязан сообщить об ошибке и выйти с кодом 1 (echo $?).
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro02-publish.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

BASE="http://localhost:8081/artifactory"

echo "=== Pro 2. publish.sh — скрипт публикации ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

VER="${1:?Использование: ./pro02-publish.sh <версия, например 1.1.0>}"

# Пропуск 1: пароль. Можно задать и переменной: PASSWORD=... ./pro02-publish.sh 1.1.0
PASSWORD="${PASSWORD:-}"
if [ -z "$PASSWORD" ]; then
  read -rsp "Пароль администратора Artifactory (из задания 3): " PASSWORD; echo
fi

# Ищем каталог приложения: рядом со скриптом или в task06-build-app
APPDIR=""
for cand in ./myapp ./task06-build-app/myapp ../task06-build-app/myapp; do
  [ -d "$cand" ] && APPDIR="$cand" && break
done
if [ -z "$APPDIR" ]; then
  echo "ОШИБКА: каталог myapp не найден. Скопируйте его из task06-build-app."
  exit 1
fi

echo "### Шаг 1. Упаковка (пропуск 2 — команда упаковки из задания 6)"
echo "\$ tar -czf myapp-$VER.tar.gz -C $APPDIR ."
tar -czf "myapp-$VER.tar.gz" -C "$APPDIR" .
ls -la "myapp-$VER.tar.gz" | cut -d' ' -f1,5,9

echo
echo "### Шаг 2. Публикация"
echo "\$ curl -u admin:*** -T myapp-$VER.tar.gz $BASE/myapp-local/myapp/$VER/myapp-$VER.tar.gz"
CODE=$(curl -s -o /tmp/pro02-upload.json -w '%{http_code}' -u "admin:$PASSWORD" \
  -T "myapp-$VER.tar.gz" "$BASE/myapp-local/myapp/$VER/myapp-$VER.tar.gz")
echo "HTTP-код: $CODE"

# Пропуск 3: код успешной загрузки — 201 (видели его в заданиях 7 и 14)
if [ "$CODE" == "201" ]; then
  echo
  grep -E '"(repo|path|size)"' /tmp/pro02-upload.json | sed 's/^/  /'
  echo "РЕЗУЛЬТАТ: опубликовано myapp-local/myapp/$VER/myapp-$VER.tar.gz"
else
  echo "ОШИБКА: публикация не удалась (HTTP $CODE)"
  cat /tmp/pro02-upload.json 2>/dev/null
  echo "Выход с кодом 1."
  exit 1
fi

# Бонус: обратное скачивание и сверка sha256 (задания 9-10)
echo
echo "### Шаг 3 (бонус). Доказываем, что артефакт доехал целым"
curl -s -u "admin:$PASSWORD" -o /tmp/pro02-download.tar.gz \
  "$BASE/myapp-local/myapp/$VER/myapp-$VER.tar.gz"
SUM_LOCAL=$(shasum -a 256 "myapp-$VER.tar.gz" | cut -d' ' -f1)
SUM_SRV=$(curl -s -u "admin:$PASSWORD" \
  "$BASE/api/storage/myapp-local/myapp/$VER/myapp-$VER.tar.gz" \
  | grep '"sha256"' | cut -d'"' -f4 | sort -u | head -n 1)
echo "  локально:  $SUM_LOCAL"
echo "  на сервере: $SUM_SRV"
if [ "$SUM_LOCAL" == "$SUM_SRV" ]; then
  echo "Целостность подтверждена."
else
  echo "ОШИБКА: суммы различаются — артефакт побился или подменён."
  rm -f /tmp/pro02-download.tar.gz
  exit 1
fi
rm -f /tmp/pro02-download.tar.gz
echo
echo "Готово. В отчёт: этот скрипт и вывод успешного запуска."
