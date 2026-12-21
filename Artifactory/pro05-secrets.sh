#!/usr/bin/env bash
# Pro 5. Секреты: убираем пароль из скриптов.
# Способ 1: переменная окружения ART_PASSWORD (см. изменённый publish.sh ниже).
# Способ 2: файл ~/.netrc для curl -n.
# Скрипт настраивает netrc, проверяет curl -n и самопроверяет publish.sh.
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro05-secrets.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

BASE="http://localhost:8081/artifactory"
NETRC="$HOME/.netrc"

echo "=== Pro 5. Секреты: убираем пароль из скриптов ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

echo "### Способ 1. Переменная окружения"
echo "Строка в publish.sh должна быть заменена на:"
echo '  PASSWORD="${ART_PASSWORD:?Задайте переменную ART_PASSWORD}"'
if [ -n "${ART_PASSWORD:-}" ]; then
  echo "ART_PASSWORD задана в текущей сессии — publish.sh запустится без ручного ввода."
else
  echo "Сейчас ART_PASSWORD не задана: скрипт publish.sh откажется запускаться — это и нужно."
  echo "Запуск: export ART_PASSWORD='ВАШ_ПАРОЛЬ' && ./pro02-publish.sh 1.2.0"
fi

echo
echo "### Способ 2. Файл ~/.netrc"
if [ -f "$NETRC" ]; then
  echo "Файл $NETRC уже существует — не трогаем."
else
  read -rsp "Пароль администратора Artifactory (для записи в netrc): " ART_PASSWORD; echo
  cat > "$NETRC" <<EOF
machine localhost
login admin
password $ART_PASSWORD
EOF
  echo "Файл $NETRC создан."
fi
chmod 600 "$NETRC"
ls -la "$NETRC" | sed 's/^/  /'
echo "chmod 600 обязателен: curl откажется читать netrc, доступный другим пользователям."

echo
echo "### Проверка: curl -n (учётные данные берутся из netrc)"
OUT=$(curl -s -n "$BASE/api/repositories")
CODE=$?
if [ -n "$OUT" ]; then
  echo "$OUT" | grep '"key"' | sed 's/^/  /'
  echo "РЕЗУЛЬТАТ: curl -n работает — репозитории получены без пароля в командной строке."
else
  echo "ОШИБКА: curl -n вернул пустой ответ (код $CODE). Проверьте содержимое $NETRC."
fi

echo
echo "### Самопроверка publish.sh на пароль в открытом виде"
if [ -f pro02-publish.sh ]; then
  if grep -q 'ART_PASSWORD' pro02-publish.sh; then
    echo "Хорошо: pro02-publish.sh берёт пароль из окружения (пропуск PASSWORD=\"...\")."
  else
    echo "Внимание: в pro02-publish.sh пароль ещё читается вводом. Замените блок чтения пароля на:"
    echo '  PASSWORD="${ART_PASSWORD:?Задайте переменную ART_PASSWORD}"'
  fi
fi

echo
echo "Ответ на вопрос отчёта — какой способ выбрать для CI-сервера и почему:"
echo "  для CI — переменные окружения/Secrets. Секреты хранятся в настройках"
echo "  CI-системы (например GitHub Secrets), не попадают в логи и в git,"
echo "  а netrc — файл на конкретной машине: его неудобно раздавать агентам CI."
echo
echo "В отчёт: изменённую строку publish.sh (выше), вывод curl -n (выше), ответ (выше)."
