# Скрипты для лабораторной JFrog Artifactory (task01–task15)

## Как пользоваться

1. Скопируйте все `.sh`-файлы в корень репозитория `artifactory-lab-students`
   (рядом с `docker-compose.yml`). Скрипт сам найдёт корень, даже если лежит глубже.
2. Установите пароль администратора (его вы задали в задании 3):

   ```bash
   export ART_PASSWORD='ВашПароль'
   ```

   Если переменную не задать — скрипт сам спросит пароль при первом запуске.
3. Выполняйте по порядку:

   ```bash
   bash task01-run.sh
   bash task02-health.sh        # подождёт готовности (до 10 минут), можно Ctrl+C и повторить
   bash task03-login.sh         # напомнит ручные шаги в браузере, проверит пароль
   bash task04-repo-ui.sh       # напомнит ручные шаги, проверит создание myapp-local
   bash task05-repo-api.sh
   bash task06-build-app.sh
   bash task07-upload.sh
   bash task08-ui-artifact.sh   # скриншот руками, скрипт сверит checksum через API
   bash task09-download.sh
   bash task10-verify.sh
   bash task11-new-version.sh
   bash task12-file-info.sh
   bash task13-pipe.sh
   bash task14-checksum.sh
   bash task15-aql.sh
   bash make_report.sh          # собирает REPORT.md из всех логов
   ```

## Что получается

- Каждая команда, которую выполняет скрипт, и её вывод дописываются в
  `report/NN-*.log` — это и есть доказательства для отчёта.
- Пароль в логи не попадает (вместо него печатается `admin:***`).
- `make_report.sh` собирает всё в один `REPORT.md`.
- Четыре скриншота делаются руками в браузере (задания 3, 4, 8, 11) —
  сохраните их как `report/03-login.png`, `report/04-repo-ui.png`,
  `report/08-ui-artifact.png`, `report/11-new-version.png` и запустите
  `make_report.sh` ещё раз.

## Перезапуск

Скрипты перезапускаемы: повторный запуск просто перезапишет лог задания.
Полный сброс стенда: `docker compose down -v && docker compose up -d`
(после этого пароль снова `password` — пройдите задание 3 заново).
