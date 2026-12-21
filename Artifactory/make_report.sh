#!/usr/bin/env bash
#
# make_report.sh — сборка REPORT.md по заданиям 00-15 (JFrog Artifactory)
# Использование: bash make_report.sh [папка_со_скриншотами]
#   По умолчанию скриншоты ищутся в ./screenshots, затем в текущей папке.
#
set -euo pipefail
shopt -s nullglob
cd "$(dirname "$0")"

SHOT_DIR="${1:-screenshots}"
OUT="REPORT.md"

# Задание -> заголовок
TITLES=(
  "00|Подготовка стенда: очистка окружения"
  "01|Запуск JFrog Artifactory через docker compose"
  "02|Первый запуск платформы (warming up)"
  "03|Онбординг и смена пароля администратора"
  "04|Создание локального репозитория myapp-local (UI)"
  "05|Проверка репозитория через API"
  "06|Сборка приложения и упаковка в tar.gz"
  "07|Публикация артефакта (HTTP 201)"
  "08|Артефакт в интерфейсе и контрольные суммы"
  "09|Скачивание артефакта (PUT -> GET)"
  "10|Проверка целостности sha256"
  "11|Выпуск версии 1.0.1"
  "12|Паспорт артефакта (storage API)"
  "13|Конвейер: извлечение sha256"
  "14|Загрузка с проверкой контрольной суммы (201/409)"
  "15|Поиск по хранилищу (AQL)"
)

# Задание -> скриншоты (фактические имена файлов)
declare -A SHOTS=(
  ["00"]="0_CleanUP.PNG"
  ["01"]="1_CleanUP.PNG Container_UP.PNG"
  ["02"]="Start_JFrog.PNG"
  ["03"]="Start_JFrog2.PNG Start_JFrog3.PNG Start_JFrog4.PNG"
  ["04"]="Start_JFrog5.PNG Start_JFrog6.PNG Start_JFrog7_repo_list.PNG"
  ["05"]="task05_.PNG"
  ["07"]="TASK07.PNG"
  ["08"]="task08.PNG"
  ["11"]="task11.PNG"
)

# Поиск скриншота: сначала в SHOT_DIR, затем в текущей папке.
# Возвращает путь для вставки в markdown.
find_shot() {
  local img="$1"
  if [ -f "$SHOT_DIR/$img" ]; then
    printf '%s' "$SHOT_DIR/$img"
  elif [ -f "$img" ]; then
    printf '%s' "$img"
  else
    return 1
  fi
}

{
  echo "# Отчёт по лабораторной работе: JFrog Artifactory — менеджер артефактов"
  echo
  echo "Дата сборки отчёта: $(date '+%Y-%m-%d %H:%M:%S')"
  echo
  echo "Стенд: Docker (docker compose), Artifactory OSS, UI: http://10.128.2.204:8082, API: http://localhost:8081"
  echo

  for row in "${TITLES[@]}"; do
    id="${row%%|*}"
    title="${row#*|}"
    echo "## Задание $id. $title"
    echo

    # Логи задания (форматы: report/NN-*.log или report/taskNN*.log)
    logs=( report/${id}-*.log report/task${id}*.log )
    if [ ${#logs[@]} -eq 0 ]; then
      echo "> Лог задания не найден в report/."
      echo
    else
      for lg in "${logs[@]}"; do
        echo "Лог: \`$lg\`"
        echo
        echo '```'
        echo "=== $lg ==="
        cat "$lg"
        echo '```'
        echo
      done
    fi

    # Скриншоты задания
    for img in ${SHOTS[$id]:-}; do
      if path="$(find_shot "$img")"; then
        echo "Скриншот: \`$path\`"
        echo
        echo "![$img]($path)"
        echo
      else
        echo "> Скриншот \`$img\` не найден (искал в $SHOT_DIR и в текущей папке) — при необходимости добавить вручную."
        echo
      fi
    done
  done

  echo "## Выводы"
  echo
  echo "1. Стенд развёрнут через docker compose: сеть, тома и контейнеры Artifactory подняты и проверены (\`docker compose ps\` — статус Up)."
  echo "2. Онбординг OSS-версии требует смены стандартного пароля admin до начала работы."
  echo "3. Локальный Generic-репозиторий \`myapp-local\` создан через UI и подтверждён через API (\`/api/repositories\`)."
  echo "4. Полный жизненный цикл артефакта пройден: сборка (tar.gz) -> публикация (201) -> скачивание -> сверка SHA-256."
  echo "5. Целостность подтверждена в обе стороны: при скачивании (задание 10) и при загрузке через checksum policy (задание 14: верная сумма -> 201, испорченная -> 409)."
  echo "6. Метаданные артефактов доступны машиночитаемо: storage API (паспорт файла) и AQL (поиск по репозиторию, пути и маске имени)."
  echo
} > "$OUT"

echo "Собран отчёт: $OUT"
