#!/usr/bin/env bash
#
# pro10-github-actions.sh — GitHub Actions workflow для публикации в Artifactory
# Скрипт создаёт .github/workflows/publish.yml и печатает инструкцию по запуску.
# Вариант по умолчанию — self-hosted runner на этой же машине (за NAT не нужно
# публичного адреса: раннер сам выходит к GitHub по исходящему соединению).
#
set -euo pipefail
cd "$(dirname "$0")"

WF_DIR=".github/workflows"
WF_FILE="$WF_DIR/publish.yml"

echo "=== Pro 10. GitHub Actions — workflow публикации ==="
echo "Дата: $(date '+%Y-%m-%d %H:%M:%S')"
echo

mkdir -p "$WF_DIR"

cat > "$WF_FILE" << 'YAML'
name: Publish to Artifactory

on:
  workflow_dispatch:          # ручной запуск: вкладка Actions -> Run workflow
    inputs:
      version:
        description: 'Версия для публикации (например 1.3.0)'
        required: true
        default: '1.3.0'

jobs:
  publish-and-deploy:
    # self-hosted runner стоит на машине со стендом: Artifactory доступен
    # по localhost. Для облака замените на: runs-on: ubuntu-latest
    runs-on: self-hosted
    steps:
      - uses: actions/checkout@v4

      - name: Шаг 1. Упаковка (как в pro02)
        run: |
          VERSION="${{ inputs.version }}"
          echo "VERSION -> $VERSION"
          tar -czf "myapp-${VERSION}.tar.gz" -C ./task06-build-app/myapp .
          sha256sum "myapp-${VERSION}.tar.gz"

      - name: Шаг 2. Публикация в myapp-local
        run: |
          VERSION="${{ inputs.version }}"
          HTTP=$(curl -s -o /dev/null -w '%{http_code}' \
            -u "$ART_USER:$ART_PASS" \
            -T "myapp-${VERSION}.tar.gz" \
            "${ART_URL}/myapp-local/myapp/${VERSION}/myapp-${VERSION}.tar.gz")
          echo "HTTP-код: $HTTP (ожидаем 201)"
          test "$HTTP" = "201"

      - name: Шаг 3. Проверка целостности (sha256 с сервера)
        run: |
          VERSION="${{ inputs.version }}"
          LOCAL=$(sha256sum "myapp-${VERSION}.tar.gz" | awk '{print $1}')
          REMOTE=$(curl -s -u "$ART_USER:$ART_PASS" \
            "${ART_URL}/api/storage/myapp-local/myapp/${VERSION}/myapp-${VERSION}.tar.gz" \
            | grep -o '"sha256" *: *"[a-f0-9]*"' | head -1 \
            | sed 's/.*"\([a-f0-9]\{64\}\)".*/\1/')
          echo "локально:  $LOCAL"
          echo "на сервере: $REMOTE"
          test "$LOCAL" = "$REMOTE"

      - name: Шаг 4. Деплой последней версии (как в pro03)
        run: |
          mkdir -p deploy
          LAST=$(curl -s -u "$ART_USER:$ART_PASS" \
            "${ART_URL}/api/storage/myapp-local/myapp/" | grep -o '[0-9]*\.[0-9]*\.[0-9]*' | sort -V | tail -1)
          echo "Последняя версия: $LAST"
          curl -s -u "$ART_USER:$ART_PASS" \
            -o "myapp-${LAST}.tar.gz" \
            "${ART_URL}/myapp-local/myapp/${LAST}/myapp-${LAST}.tar.gz"
          tar -xzf "myapp-${LAST}.tar.gz" -C deploy
          echo "deploy/VERSION: $(cat deploy/VERSION)"

        env:
          ART_USER: ${{ secrets.ARTIFACTORY_USER }}
          ART_PASS: ${{ secrets.ARTIFACTORY_PASSWORD }}
          ART_URL:  ${{ secrets.ARTIFACTORY_URL }}
YAML

echo "Файл workflow создан: $WF_FILE"
echo

### Самопроверка: YAML читается и ключевые блоки на месте
echo "### Самопроверка workflow"
for PATTERN in "runs-on: self-hosted" "ARTIFACTORY_USER" "ARTIFACTORY_PASSWORD" "ARTIFACTORY_URL" "workflow_dispatch"; do
  if grep -q "$PATTERN" "$WF_FILE"; then
    echo "  есть: $PATTERN"
  else
    echo "  ОШИБКА: не найдено: $PATTERN" >&2
    exit 1
  fi
done
echo

cat << 'INSTR'

### Как запустить (self-hosted runner на этой машине, NAT не мешает)

1. Залейте workspace в репозиторий GitHub (скрипты pro02/pro03, каталог
   task06-build-app/myapp и созданный .github/workflows/publish.yml).

2. Secrets в репозитории (Settings -> Secrets and variables -> Actions):
     ARTIFACTORY_URL      = http://localhost:8081/artifactory
     ARTIFACTORY_USER     = admin
     ARTIFACTORY_PASSWORD = <пароль admin из задания 3>
   С self-hosted runner'ом на этой же машине localhost — правильный адрес.

3. Зарегистрируйте runner на стенде:
     GitHub -> ваш репозиторий -> Settings -> Actions -> Runners ->
     New self-hosted runner (Linux x64) — GitHub покажет готовые команды:
       mkdir actions-runner && cd actions-runner
       curl -o  https://github.com/actions/runner/releases/download/...   (ссылка со страницы)
       ./config.sh --url https://github.com/<ваш-логин>/<репозиторий> --token <токен-со-страницы>
       ./run.sh
   Раннер подключается к GitHub исходящим соединением — за NAT это работает.

4. Запуск: вкладка Actions -> Publish to Artifactory -> Run workflow ->
   укажите версию (например 1.3.0) -> Run. В логе job'а будут все четыре шага.

В отчёт: файл publish.yml, скриншот secrets, лог успешного запуска job'а
(все шаги зелёные, sha256 совпал, deploy/VERSION совпал).
INSTR

