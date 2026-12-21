#!/usr/bin/env bash
# Задание 1. Запуск стенда Artifactory
source "$(dirname "$0")/config.sh"
start_log "01-run.log" "Задание 1. Запуск стенда"

echo "### Шаг 1. Docker работает?"
echo "\$ docker version"
docker version || { echo "ОШИБКА: Docker не отвечает. Запустите Docker Desktop и повторите."; exit 1; }

echo
echo "### Шаг 2. Корень репозитория"
echo "Корень репозитория: $(pwd)"
if [ -f docker-compose.yml ]; then
  echo "docker-compose.yml найден — мы на месте."
else
  echo "ОШИБКА: docker-compose.yml не найден в $(pwd). Положите скрипты в корень репозитория."
  exit 1
fi

echo
echo "### Шаг 3. Запуск стенда"
echo "\$ docker compose up -d"
docker compose up -d || { echo "ОШИБКА: не удалось поднять стенд."; exit 1; }

echo
echo "### Шаг 4. Проверка контейнеров"
echo "\$ docker compose ps"
docker compose ps

echo
echo "Ожидаемый результат: две строки (artifactory, artifactory-postgres) со статусом Up."
echo "Если artifactory только что создан — сервис внутри поднимается 3-7 минут (задание 2)."
