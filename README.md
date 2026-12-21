# Лабораторная работа: JFrog Artifactory

**Что делаем:** поднимаем свой менеджер артефактов и учимся работать
с ним из командной строки: публиковать, скачивать, проверять,
автоматизировать.


## Карта заданий

**Базовый уровень**

| Папка | Тема |
|---|---|
| `task01-run` | Запуск стенда |
| `task02-health` | Проверка готовности |
| `task03-login` | Вход в интерфейс, смена пароля |
| `task04-repo-ui` | Создание репозитория в интерфейсе |
| `task05-repo-api` | Список репозиториев через API |
| `task06-build-app` | Приложение и архив |
| `task07-upload` | Публикация артефакта |
| `task08-ui-artifact` | Артефакт в интерфейсе |
| `task09-download` | Скачивание |
| `task10-verify` | Проверка целостности (sha256) |
| `task11-new-version` | Выпуск версии 1.0.1 |
| `task12-file-info` | Паспорт артефакта через API |
| `task13-pipe` | Конвейер: достаём sha256 |
| `task14-checksum` | Загрузка с проверкой суммы |
| `task15-aql` | Поиск по хранилищу (AQL) |

**Про-уровень**

| Папка | Тема |
|---|---|
| `pro01-cleanup` | Retention: чистка старых версий |
| `pro02-publish` | Полноценный скрипт публикации |
| `pro03-deploy` | Скрипт деплоя последней версии |
| `pro04-permissions` | Права доступа |
| `pro05-secrets` | Пароли вне кода (env, .netrc) |
| `pro06-remote` | Remote-репозиторий и кэш |
| `pro07-virtual` | Virtual-репозиторий |
| `pro08-promotion` | Promotion: из dev в прод |
| `pro09-pipeline` | Мини-CI/CD: publish + deploy |
| `pro10-ci` | GitHub Actions |

## Где что лежит
Скрипты sh для автоматизации выполнения заданий

Отчеты по прохождению заданий в папке /0_report 
  базового уровня в файле TASKs_01_15_Report.pdf https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/0_report/TASKs_01_15_Report.pdf
  
  PRO уровня в файле  PRO_TASKs_01_10_Report.pdf     https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/0_report/PRO_TASKs_01_10_Report.pdf

Скриншоты экранов в папке /screenshots
  https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/screenshots

Настройка для автоматизации задач в папке /.github
  https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/.github