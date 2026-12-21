#!/usr/bin/env bash
# Pro 7. Virtual-репозиторий: один URL поверх local и remote.
# Подготовка (В UI, см. README pro07): virtual-репозиторий myapp-all, тип Maven,
# внутри — maven-central (и example-repo-local/myapp-local, если делаете Generic-вариант).
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro07-virtual.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

BASE="http://localhost:8081/artifactory"
JAR="junit/junit/4.13.2/junit-4.13.2.jar"

echo "=== Pro 7. Virtual-репозиторий ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

read -rsp "Пароль администратора Artifactory (из задания 3): " ART_PASSWORD; echo

echo "### Шаг 2. Скачиваем внешний пакет через virtual-репозиторий"
echo "\$ curl -s -u admin:*** -o /dev/null $BASE/myapp-all/$JAR"
CODE=$(curl -s -u "admin:$ART_PASSWORD" -o /dev/null -w '%{http_code}' "$BASE/myapp-all/$JAR")
echo "HTTP-код: $CODE"

echo
echo "### Контроль: тот же файл напрямую через maven-central"
CODE2=$(curl -s -u "admin:$ART_PASSWORD" -o /dev/null -w '%{http_code}' "$BASE/maven-central/$JAR")
echo "HTTP-код: $CODE2"

if [ "$CODE" == "200" ]; then
  echo
  echo "РЕЗУЛЬТАТ: файл получен через myapp-all (HTTP $CODE), хотя в virtual ничего не загружали —"
  echo "Artifactory нашёл его в maven-central и отдал через единый URL."
else
  echo
  echo "ВНИМАНИЕ: HTTP $CODE. Проверьте, что virtual-репозиторий myapp-all создан"
  echo "и что maven-central добавлен в его список репозиториев."
fi

echo
echo "Ответ на вопрос шага 3 (по желанию) — что будет при одинаковом пути в local и remote:"
echo "  Artifactory отдаёт файл из первого репозитория в порядке списка настроек virtual."
echo "  Порядок важен для безопасности (dependency confusion): если remote стоит раньше,"
echo "  злоумышленник может опубликовать во внешнем репозитории пакет с тем же именем"
echo "  и путём, что и ваш внутренний, — и клиенты получат подменённую версию."
echo "  Поэтому СВОИ репозитории в virtual ставят первыми."
echo
echo "В отчёт: код ответа из шага 2 ($CODE) и ответ на вопрос (выше)."
