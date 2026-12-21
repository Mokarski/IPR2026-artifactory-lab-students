#!/usr/bin/env bash
# Pro 9. pipeline.sh — мини-CI/CD: публикация -> деплой -> сверка версии.
# Склеивает скрипты из pro02 и pro03. set -euo pipefail — "упасть при первой ошибке".
# Использование: ./pro09-pipeline.sh 1.3.0
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro09-pipeline.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

echo "=== Pro 9. pipeline.sh — мини-CI/CD ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo

VER="${1:?Использование: ./pro09-pipeline.sh <версия, например 1.3.0>}"
echo "Целевая версия: $VER"

# Ищем скрипты pro02 и pro03 (рядом или в папках курса)
if [ -f pro02-publish.sh ]; then
  PUBLISH=./pro02-publish.sh
elif [ -f ../pro02-publish.sh ]; then
  PUBLISH=../pro02-publish.sh
else
  echo "ОШИБКА: не найден pro02-publish.sh." >&2
  exit 1
fi
if [ -f pro03-deploy.sh ]; then
  DEPLOY=./pro03-deploy.sh
  DEPLOY_DIR=deploy
elif [ -f ../pro03-deploy.sh ]; then
  DEPLOY=../pro03-deploy.sh
  DEPLOY_DIR=../deploy
else
  echo "ОШИБКА: не найден pro03-deploy.sh." >&2
  exit 1
fi

echo
echo "### Этап 1. Публикация (пропуск 1 — запуск скрипта публикации из pro02, версия аргументом)"
"$PUBLISH" "$VER"

echo
echo "### Этап 2. Деплой (пропуск 2 — запуск скрипта деплоя из pro03)"
"$DEPLOY"

echo
echo "### Этап 3. Проверка: что развернулось"
DEPLOYED=$(cat "$DEPLOY_DIR/VERSION")
echo "  Запрошенная версия: $VER"
echo "  В deploy/VERSION:  $DEPLOYED"

# Пропуск 3: условие сравнения — запрошенная версия должна совпасть с содержимым deploy/VERSION
if [ "$DEPLOYED" == "$VER" ]; then
  echo
  echo "РЕЗУЛЬТАТ: В продуктиве версия $DEPLOYED"
else
  echo
  echo "ОШИБКА: в продуктиве $DEPLOYED, ожидалась $VER"
  exit 1
fi

echo
echo "Проверка на честность: запустите ./pro09-pipeline.sh 9.9.9 без публикации такой версии —"
echo "пайплайн упадёт на этапе публикации (set -euo pipefail прекращает работу при первой ошибке)."
echo
echo "В отчёт: этот скрипт и вывод успешного прогона (выше)."
