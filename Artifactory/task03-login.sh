#!/usr/bin/env bash
# Задание 3. Вход в интерфейс и смена пароля (ручные шаги + автопроверка)
source "$(dirname "$0")/config.sh"
start_log "03-login.log" "Задание 3. Вход в интерфейс и смена пароля"

cat <<'MANUAL'
Эти шаги выполняются руками в браузере (автоматизировать мастер нельзя):

  1. Откройте http://localhost:8082
  2. Username: admin   Password: password
  3. Мастер первичной настройки: задайте НОВЫЙ пароль и обязательно запишите его.
     Остальные шаги мастера — Skip.
  4. Убедитесь, что открылся главный экран (слева меню, сверху Application/Administration).

Сделайте скриншот главного экрана — он пойдёт в отчёт (report/03-login.png).

MANUAL

echo "### Автопроверка: пароль подходит к API?"
echo "\$ curl -u admin:*** $BASE_URL/artifactory/api/system/ping"
ping="$(curl -s -o /dev/null -w '%{http_code}' -u "admin:$PASSWORD" "$BASE_URL/artifactory/api/system/ping")"
echo "HTTP-код: $ping"
echo
if [ "$ping" = "200" ]; then
  echo "РЕЗУЛЬТАТ: пароль принят API (200)."
  echo "Если пароль ещё стандартный (password) — смените его в мастере и запустите скрипт заново"
  echo "с новой переменной: export ART_PASSWORD='новый пароль'"
else
  echo "ПРОБЛЕМА: API не принял пароль (код $ping)."
  echo "Смените пароль в интерфейсе (шаги выше) и запустите:"
  echo "  export ART_PASSWORD='ваш новый пароль'"
  echo "  bash task03-login.sh"
  exit 1
fi
