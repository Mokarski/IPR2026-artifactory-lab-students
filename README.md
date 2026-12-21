# Лабораторная работа: JFrog Artifactory

<div align="center">

![JFrog Artifactory](https://img.shields.io/badge/JFrog-Artifactory-40BE5A?logo=jfrog&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/OS-Linux-blue)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub-Actions-2088FF?logo=githubactions&logoColor=white)
![Status](https://img.shields.io/badge/Status-Done-32CD32)

</div>

> **Что делаем:** поднимаем свой менеджер артефактов и учимся работать с ним
> из командной строки: публиковать, скачивать, проверять, автоматизировать.

---

## 📌 Оглавление

- [О проекте](#-о-проекте)
- [Карта заданий](#-карта-заданий)
  - [Базовый уровень](#базовый-уровень-task01--task15)
  - [Про-уровень](#про-уровень-pro01--pro10)
- [Где что лежит](#-где-что-лежит)
- [Как проходит полный цикл](#-как-проходит-полный-цикл)
- [Скриншоты](#-скриншоты)
- [Отчёты](#-отчёты)
- [Быстрый старт](#-быстрый-старт)

---

## 🎯 О проекте

Репозиторий — отчёт по лабораторной работе с **JFrog Artifactory**
(SUSE Registry, Community Edition) на стенде Debian Linux.

Работа разделена на два уровня сложности:

1. **Базовый уровень (`task01`–`task15`)** — основы: запуск стенда, работа
   с интерфейсом и REST API, публикация и скачивание артефактов,
   контрольные суммы, версии и поиск по хранилищу (AQL).
2. **Про-уровень (`pro01`–`pro10`)** — production-подходы: retention-чистка,
   полноценные скрипты публикации и деплоя, права доступа, секреты,
   remote/virtual репозитории, промоция dev → prod, мини-CI/CD и
   полноценный CI-пайплайн на GitHub Actions.

---

## 🗺 Карта заданий

### Базовый уровень (`task01`–`task15`)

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

### Про-уровень (`pro01`–`pro10`)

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

---

## 📂 Где что лежит

| Раздел | Путь | Описание |
|---|---|---|
| Скрипты | корень репозитория и папки `task*` / `pro*` | `sh`-скрипты для автоматизации выполнения заданий |
| Отчёты | [`0_report/`](./0_report) | отчёты по прохождению заданий |
| Скриншоты | [`screenshots/`](./screenshots) | снимки экранов всех этапов + их описания в [`screenshots/README.md`](./screenshots/README.md) |
| CI | [`.github/`](./.github) | настройки автоматизации (workflow GitHub Actions) |

### Отчёты

- **Базовый уровень** — [`0_report/TASKs_01_15_Report.pdf`](https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/0_report/TASKs_01_15_Report.pdf)
- **PRO-уровень** — [`0_report/PRO_TASKs_01_10_Report.pdf`](https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/0_report/PRO_TASKs_01_10_Report.pdf)

### Скриншоты

Все снимки экранов — в папке [`screenshots/`](https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/screenshots).
Что изображено на каждом — в навигаторе [`screenshots/README.md`](./screenshots/README.md).

### Автоматизация (CI)

Workflow для GitHub Actions — в папке [`.github/`](https://github.com/Mokarski/IPR2026-artifactory-lab-students/tree/main/.github):

- `.github/workflows/publish.yml` — пайплайн **publish-and-deploy**:
  упаковка приложения в архив → публикация в репозиторий `myapp-local`
  через REST API → сверка sha256 на сервере → деплой последней версии;
- секреты `ARTIFACTORY_USER`, `ARTIFACTORY_PASSWORD`, `ARTIFACTORY_URL`
  задаются в *Settings → Secrets and variables → Actions* и не хранятся
  в коде.

---

## 🔄 Как проходит полный цикл

```text
 [сборка]                [публикация]                 [проверка]              [деплой]
task06: myapp →   pro02 / pro10 (CI): POST в   task10 / pro10: сверка     pro03 / pro10:
tar.gz + VERSION    myapp-local, HTTP 201        sha256 локально/сервер    деплой последней
                                                                           версии из Artifactory
```

Тот же путь, что и в реальной жизни: артефакт собирается один раз,
дальше все получают его **из хранилища**, а не пересобирают руками.

---

## 🚀 Быстрый старт

```bash
# 1. Запуск стенда (Artifactory в Docker)
./task01-run.sh

# 2. Дождаться готовности и проверить health
./task02-health.sh

# 3. Логин и смена пароля
./task03-login.sh

# 4. Публикация артефакта версии 1.3.0
./pro02-publish.sh

# 5. Деплой последней версии из Artifactory
./pro03-deploy.sh
```

Для CI-задания (`pro10`) — см. [`.github/workflows/publish.yml`](./.github/workflows/publish.yml)
и настройки секретов в разделе «Автоматизация (CI)».

---

## 🧹 Очистка стенда

После выполнения серии заданий окружение можно привести к исходному состоянию:

```bash
./00-cleanup.sh
```

---

<div align="center">

**Учебный курс: SQL/DevOps — моделирование и управление базами данных · 2026**

</div>
