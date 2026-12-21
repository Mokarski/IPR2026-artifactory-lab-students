#!/usr/bin/env bash
# Задание 2. Ожидание готовности (healthcheck)
source "$(dirname "$0")/config.sh"
start_log "02-health.log" "Задание 2. Ожидание готовности"

HEALTH_URL="$UI_URL/router/api/v1/system/health"
echo "Проверяем $HEALTH_URL каждые 30 секунд (первые запуски занимают 3-7 минут)."
echo

code="000"
for i in $(seq 1 20); do
  code="$(curl -s -o /tmp/af_health.json -w '%{http_code}' "$HEALTH_URL" 2>/dev/null || echo 000)"
  if [ "$code" = "200" ]; then
    echo "Попытка $i: код $code — сервис готов."
    break
  fi
  echo "Попытка $i: код $code — сервис ещё не готов, жду 30 секунд... (docker compose logs -f — чтобы смотреть внутрь)"
  sleep 30
done

echo
echo "### Итог health-проверки"
echo "\$ curl $HEALTH_URL"
echo "HTTP-код: $code"
cat /tmp/af_health.json 2>/dev/null
echo
echo

if [ "$code" = "200" ]; then
  echo "### Проверка UI"
  ui_code="$(curl -s -o /dev/null -w '%{http_code}' "$UI_URL/ui/")"
  echo "\$ curl -o /dev/null -w '%{http_code}' $UI_URL/ui/"
  echo "HTTP-код: $ui_code"
  if [ "$ui_code" = "200" ]; then
    echo
    echo "РЕЗУЛЬТАТ: health=200, UI=200 — стенд готов."
  else
    echo "ВНИМАНИЕ: UI отвечает $ui_code (ожидался 200). Проверьте строку JF_JFCONNECT_ENABLED в docker-compose.yml."
  fi
else
  echo "РЕЗУЛЬТАТ: за 10 минут сервис не поднялся. Смотрите: docker compose logs -f"
  exit 1
fi
