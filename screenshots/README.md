# 📸 Скриншоты — лабораторный курс «JFrog Artifactory + CI/CD»

![JFrog Artifactory](https://img.shields.io/badge/JFrog-Artifactory%20OSS-00A86B?logo=jfrog&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-self--hosted%20runner-2088FF?logo=githubactions&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-compose-2496ED?logo=docker&logoColor=white)
![License](https://img.shields.io/badge/учебный-проект-8A2BE2)

> Все ключевые этапы прохождения лабораторных заданий уровня **task** (task01–task15)
> и уровня **pro** (pro01–pro10) зафиксированы скриншотами и разложены по папкам.
> Этот файл — навигатор по снимкам: что на них изображено и к какому шагу относится.

---

## 📑 Содержание

1. [Подготовка стенда: запуск Artifactory](#-подготовка-стенда-запуск-artifactory)
2. [Очистка окружения](#-очистка-окружения)
3. [Базовый уровень: задания task](#-базовый-уровень-задания-task)
4. [Продвинутый уровень: задания pro](#-продвинутый-уровень-задания-pro)
5. [CI/CD: GitHub Actions → Artifactory (pro10)](#-cicd-github-actions--artifactory-pro10)

---

## 🚀 Подготовка стенда: запуск Artifactory

Контейнер с JFrog Artifactory поднимается через `docker-compose.yml`,
первичный вход выполняется под учёткой `admin`, затем создаётся пароль
и проверяется список репозиториев, созданных по умолчанию.

| Файл | Что показано |
|---|---|
| `Container_UP.PNG` | Контейнер Artifactory запущен: статус контейнера в Docker после старта |
| `Start_JFrog.PNG` | Первый вход в веб-интерфейс JFrog Platform |
| `Start_JFrog2.PNG` | Мастер первичной настройки платформы |
| `Start_JFrog3.PNG` | Вход под пользователем `admin`, установка пароля администратора |
| `Start_JFrog4.PNG` | Главная страница Artifactory после настройки |
| `Start_JFrog5.PNG` | Дашборд платформы: сервисы и состояние системы |
| `Start_JFrog6.PNG` | Раздел Administration: подтверждение прав администратора |
| `Start_JFrog7_repo_list.PNG` | Список репозиториев, созданных Artifactory по умолчанию |

---

## 🧹 Очистка окружения

Скрипт `00-cleanup.sh` останавливает и удаляет контейнер, тома и рабочие
каталоги — используется перед началом и для повторных прогонов лабораторной.

| Файл | Что показано |
|---|---|
| `0_CleanUP.PNG` | Очистка окружения **до** начала работы: контейнеров и данных ещё нет |
| `1_CleanUP.PNG` | Очистка окружения **после** прохождения заданий: всё удалено, стенд чист |

---

## 🧪 Базовый уровень: задания task

| Файл | Задание | Что показано |
|---|---|---|
| `task05_.PNG` | task05 | Создание локального репозитория `myapp-local` через REST API |
| `TASK07.PNG` | task07 | Загрузка артефакта в `myapp-local` (скрипт `upload.sh` / API) |
| `task08.PNG` | task08 | Просмотр загруженного артефакта в веб-интерфейсе Artifactory |
| `task11.PNG` | task11 | Публикация новой версии приложения (`myapp` 1.2.0) |

---

## 🛡️ Продвинутый уровень: задания pro

### pro04 — Пользователи и права доступа

Создаётся пользователь `developer`, для него настраивается разрешение
`myapp-dev`: право на чтение, публикацию и управление без прав администратора.

| Файл | Что показано |
|---|---|
| `pro04-permissions_0.PNG` | Список пользователей: `admin`, `anonymous`, `developer` (группа `readers`) |
| `pro04-permissions1.PNG` | Список разрешений; среди них — созданное разрешение `myapp-dev` |
| `pro04-permissions2.PNG` | Окно Edit Repositories: выбор репозитория `myapp-local` в качестве цели разрешения |
| `pro04-permissions3.PNG` | Права пользователя `developer` на `myapp-dev`: Read, Annotate, Deploy/Cache, Manage Xray Metadata |

### pro06 — Remote-репозиторий (кэширующий прокси)

Создаётся remote-репозиторий `maven-central` с проксированием Maven Central;
первое обращение скачивает артефакт из интернета, дальше он отдаётся из кэша.

| Файл | Что показано |
|---|---|
| `pro06-remote.PNG` | Форма создания remote-репозитория: key `maven-central`, URL `https://repo1.maven.org/maven2/` |
| `pro06-remote2.PNG` | Результат: артефакт `junit-4.13.2.jar` в `maven-central-cache` — прокси отработал |

### pro08 — Промоция артефакта между окружениями

Под создаются отдельные локальные репозитории для dev- и prod-окружений;
артефакт «промоится» из dev в prod копированием между репозиториями.

| Файл | Что показано |
|---|---|
| `pro08-promotion.PNG` | Список репозиториев после создания `myapp-prod`: `myapp-dev`, `myapp-prod`, `myapp-all`, `maven-central`, `myapp-local` |

---

## ⚙️ CI/CD: GitHub Actions → Artifactory (pro10)

Финальное задание курса: self-hosted runner регистрируется в репозитории,
доступ к Artifactory передаётся через GitHub Secrets, workflow
`.github/workflows/publish.yml` собирает архив `myapp`, публикует его
в `myapp-local`, сверяет контрольные суммы SHA-256 и разворачивает
последнюю версию в каталог `deploy`.

Путь до зелёного job'а: первый запуск упал на упаковке (в репозитории не было
каталога с приложением из-за `.gitignore`), второй — на malformed URL из секрета.
После исправлений запуск №4 прошёл полностью.

### Регистрация self-hosted runner

| Файл | Что показано |
|---|---|
| `pro10_setup_runner.PNG` | Регистрация runner'а: `./config.sh --url ... --token ...`, баннер GitHub Actions Self-hosted runner registration |
| `pro10_setup_runner2.PNG` | Завершение регистрации: имя runner'а, лейблы, рабочая папка |
| `pro10_setup_runner3.PNG` | Runner зарегистрирован и ожидает задачу: `Listening for Jobs` |

### Настройка секретов репозитория

| Файл | Что показано |
|---|---|
| `pro10-Git_settings.PNG` | Repository secrets: `ARTIFACTORY_USER`, `ARTIFACTORY_PASSWORD`, `ARTIFACTORY_URL` |

### Запуск и отладка workflow

| Файл | Что показано |
|---|---|
| `pro10-Git_Runner_Publish.PNG` | Ручной запуск workflow: Run workflow, версия `1.3.0` |
| `pro10-Git_Runner_Publish2.PNG` | Неудачный запуск: лог упавшего шага и разбор ошибки |
| `pro10-Git_Runner_Publish3.PNG` | Успешный запуск №4: все шаги пройдены — публикация (HTTP 201), сверка sha256, деплой `1.3.0` |

---

## 🔗 См. также

- **REPORT.md** — полный текстовый отчёт по всем заданиям с командами и выводом;
- **Artifactory/** — скрипты каждого задания и их README;
- **.github/workflows/publish.yml** — CI-workflow последнего задания.

---

*Скриншоты сняты на стенде Debian (VirtualBox), Artifactory 7.x (Open Source) в Docker,
runner GitHub Actions 2.338.2. Даты: 20–21 декабря 2026 г.*
