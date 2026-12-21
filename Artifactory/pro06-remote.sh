#!/usr/bin/env bash
# Pro 6. Remote-репозиторий: кэш для внешнего мира.
# Подготовка (В UI, см. README pro06): remote-репозиторий maven-central,
# тип Maven, URL https://repo1.maven.org/maven2
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p report
LOG="report/pro06-remote.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1

BASE="http://localhost:8081/artifactory"
JAR="junit/junit/4.13.2/junit-4.13.2.jar"
URL="$BASE/maven-central/$JAR"

echo "=== Pro 6. Remote-репозиторий: кэш ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Хост: $BASE"
echo

read -rsp "Пароль администратора Artifactory (из задания 3): " ART_PASSWORD; echo

echo "### Шаг 2. Первая загрузка (файл тянется из Maven Central в кэш)"
R1=$(curl -s -u "admin:$ART_PASSWORD" -o /dev/null -w 'HTTP=%{http_code} время=%{time_total}с' "$URL")
echo "  $R1"
CODE1=$(echo "$R1" | grep -o 'HTTP=[0-9]*' | cut -d= -f2)
T1=$(echo "$R1" | grep -o 'время=[0-9.]*' | cut -d= -f2)

echo
echo "### Шаг 3. Вторая загрузка того же файла (отдаётся из кэша)"
R2=$(curl -s -u "admin:$ART_PASSWORD" -o /dev/null -w 'HTTP=%{http_code} время=%{time_total}с' "$URL")
echo "  $R2"
T2=$(echo "$R2" | grep -o 'время=[0-9.]*' | cut -d= -f2)

echo
echo "### Шаг 4. Файл в кэше (проверка через storage API)"
curl -s -u "admin:$ART_PASSWORD" "$BASE/api/storage/maven-central/$JAR" \
  | grep -E '"(size|created)"' | sed 's/^/  /'

echo
echo "Сравнение времени (первая -> вторая): $T1с -> $T2с"
if [ -n "$T1" ] && [ -n "$T2" ]; then
  FASTER=$(python3 -c "print('да' if float('$T2') < float('$T1') else 'нет')" 2>/dev/null || echo "?")
  echo "Второй запрос быстрее: $FASTER"
fi

if [ "$CODE1" != "200" ]; then
  echo
  echo "ВНИМАНИЕ: первый запрос вернул HTTP $CODE1."
  echo "Проверьте: 1) есть ли у машины доступ в интернет; 2) создан ли remote-репозиторий maven-central в UI."
fi

echo
echo "Ответ на вопрос отчёта — чем remote отличается от local:"
echo "  local — храним СВОИ артефакты, туда публикуем сами;"
echo "  remote — зеркало ВНЕШНЕГО хранилища: публикать в него нельзя,"
echo "  файлы попадают в кэш автоматически при первом запросе."
echo
echo "В отчёт: время первой и второй загрузки (выше), скриншот кэша в дереве Artifacts -> maven-central."
