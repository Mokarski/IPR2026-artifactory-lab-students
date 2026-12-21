# Отчёт по лабораторной работе: JFrog Artifactory — менеджер артефактов

Дата сборки отчёта: 2026-12-21 07:20:04

Стенд: Docker (docker compose), Artifactory OSS, UI: http://10.128.2.204:8082, API: http://localhost:8081

## Задание 00. Подготовка стенда: очистка окружения

Лог: `report/00-cleanup.log`

```
=== report/00-cleanup.log ===
Очистка стенда Artifactory — 2026-12-21 04:37:59
Корень репозитория: /home/root/Artifactory

=== Шаг 1. Проверка Docker ===
✔  Docker работает: 29.10.2

=== Шаг 2. Остановка проекта из docker-compose.yml ===
✔  Compose-проект остановлен, тома удалены.

=== Шаг 3. Поиск старых контейнеров Artifactory/JFrog ===
✔  Старых контейнеров по именам artifactory/jfrog не найдено.

=== Шаг 4. Поиск и удаление томов с данными ===
✔  Томов artifactory/jfrog не найдено.

=== Шаг 5. Очистка сетей лаборатории ===
✔  Профильных сетей не найдено.
✔  Висячие сети удалены.

=== Шаг 6. Образы JFrog ===
✔  Образов artifactory/jfrog не найдено.
⚠  Образ postgres (~200–300 МБ) не трогаю: под него может быть завязано что-то ещё.
⚠  Если нужен — удалите вручную: docker rmi postgres:<версия>

=== Шаг 7. Проверка портов 8082 и 8081 ===
✔  Порт 8082 свободен.
✔  Порт 8081 свободен.

=== Шаг 8. Итоговое состояние ===
NAMES      STATUS                    IMAGE
demo-app   Exited (137) 2 days ago   localhost:8081/docker/mokarski/pipeline-lab:0.1.0
DRIVER    VOLUME NAME
local     pipeline-lab-students_postgres_data
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          4         1         464.9MB   332.6MB (71%)
Containers      1         0         164.5kB   164.5kB (100%)
Local Volumes   1         0         75.78MB   75.78MB (100%)
Build Cache     0         0         0B        0B

Очистка завершена. Теперь можно запускать: bash task01-run.sh
Лог сохранён: /home/root/Artifactory/report/00-cleanup.log
```

Скриншот: `screenshots/0_CleanUP.PNG`

![0_CleanUP.PNG](screenshots/0_CleanUP.PNG)

## Задание 01. Запуск JFrog Artifactory через docker compose

Лог: `report/01-run.log`

```
=== report/01-run.log ===
=== Задание 1. Запуск стенда ===
Дата: 2026-12-21 04:38:39
Хост: http://localhost:8081

### Шаг 1. Docker работает?
$ docker version
Client: Docker Engine - Community
 Version:           29.10.2
 API version:       1.57
 Go version:        go1.27.5
 Git commit:        57d3ebd
 Built:             Thu Dec 10 20:25:58 2026
 OS/Arch:           linux/amd64
 Context:           default

Server: Docker Engine - Community
 Engine:
  Version:          29.10.2
  API version:      1.57 (minimum version 1.40)
  Go version:       go1.27.5
  Git commit:       d47b472
  Built:            Thu Dec 10 20:26:38 2026
  OS/Arch:          linux/amd64
  Experimental:     false
 containerd:
  Version:          v2.4.3
  GitCommit:        4c315d1b6e22360ebab31214e9e4302f503988df
 runc:
  Version:          1.5.3
  GitCommit:        v1.5.3-0-g46365c62
 docker-init:
  Version:          0.19.0
  GitCommit:        de40ad0

### Шаг 2. Корень репозитория
Корень репозитория: /home/root/Artifactory
docker-compose.yml найден — мы на месте.

### Шаг 3. Запуск стенда
$ docker compose up -d
 Image releases-docker.jfrog.io/jfrog/artifactory-oss:latest Pulling 
 67ed6ac68c7a Pulling fs layer 0B
 a016638a05ab Pulling fs layer 0B
 4f4fb700ef54 Pulling fs layer 0B
 03a93f61d5bc Pulling fs layer 0B
 bfc6e5f6009f Pulling fs layer 0B
 26a8f088c268 Pulling fs layer 0B
 bb8a18597d0f Pulling fs layer 0B
 25bba7788f4f Pulling fs layer 0B
 8d5cb9b58f57 Pulling fs layer 0B
 7b4ff975677c Pulling fs layer 0B
 87126bef2d60 Pulling fs layer 0B
 212f0ec9b067 Pulling fs layer 0B
 cb1bed33f075 Pulling fs layer 0B
 2a9448089c82 Pulling fs layer 0B
 0aab46daad8b Pulling fs layer 0B
 800e54f99bc8 Pulling fs layer 0B
 ca2388ea23e9 Pulling fs layer 0B
 72a7b0c3cfe1 Pulling fs layer 0B
 26a8f088c268 Waiting 0B
 bb8a18597d0f Waiting 0B
 25bba7788f4f Waiting 0B
 8d5cb9b58f57 Waiting 0B
 7b4ff975677c Waiting 0B
 87126bef2d60 Waiting 0B
 03a93f61d5bc Waiting 0B
 bfc6e5f6009f Waiting 0B
 cb1bed33f075 Waiting 0B
 2a9448089c82 Waiting 0B
 0aab46daad8b Waiting 0B
 800e54f99bc8 Waiting 0B
 ca2388ea23e9 Waiting 0B
 72a7b0c3cfe1 Waiting 0B
 212f0ec9b067 Waiting 0B
 4f4fb700ef54 Downloading 32B
 4f4fb700ef54 Verifying Checksum 0B
 4f4fb700ef54 Download complete 0B
 03a93f61d5bc Downloading 239B
 03a93f61d5bc Verifying Checksum 0B
 03a93f61d5bc Download complete 0B
 a016638a05ab Downloading 15.66kB
 67ed6ac68c7a Downloading 310.5kB
 a016638a05ab Downloading 343.9kB
 a016638a05ab Downloading 834.9kB
 bfc6e5f6009f Downloading 146.7kB
 67ed6ac68c7a Downloading 933.1kB
 a016638a05ab Downloading 898.9kB
 a016638a05ab Verifying Checksum 0B
 a016638a05ab Download complete 0B
 bfc6e5f6009f Downloading 589.1kB
 26a8f088c268 Downloading 239B
 26a8f088c268 Downloading 4.697kB
 26a8f088c268 Verifying Checksum 0B
 26a8f088c268 Download complete 0B
 67ed6ac68c7a Downloading 2.178MB
 bfc6e5f6009f Downloading 1.179MB
 bb8a18597d0f Downloading 240B
 bb8a18597d0f Downloading 687B
 bb8a18597d0f Verifying Checksum 0B
 bb8a18597d0f Download complete 0B
 bfc6e5f6009f Downloading 1.916MB
 67ed6ac68c7a Downloading 3.423MB
 25bba7788f4f Downloading 240B
 25bba7788f4f Downloading 603B
 25bba7788f4f Verifying Checksum 0B
 25bba7788f4f Download complete 0B
 bfc6e5f6009f Downloading 2.359MB
 8d5cb9b58f57 Downloading 239B
 8d5cb9b58f57 Verifying Checksum 0B
 8d5cb9b58f57 Download complete 0B
 bfc6e5f6009f Downloading 2.948MB
 67ed6ac68c7a Downloading 4.669MB
 bfc6e5f6009f Downloading 4.275MB
 bfc6e5f6009f Downloading 5.013MB
 7b4ff975677c Downloading 16.38kB
 67ed6ac68c7a Downloading 6.848MB
 7b4ff975677c Downloading 62.83kB
 bfc6e5f6009f Downloading 5.308MB
 7b4ff975677c Downloading 270.7kB
 7b4ff975677c Verifying Checksum 0B
 7b4ff975677c Download complete 0B
 67ed6ac68c7a Downloading 7.159MB
 bfc6e5f6009f Downloading 6.045MB
 67ed6ac68c7a Downloading 8.404MB
 bfc6e5f6009f Downloading 7.077MB
 87126bef2d60 Downloading 227B
 87126bef2d60 Download complete 0B
 67ed6ac68c7a Downloading 9.649MB
 bfc6e5f6009f Downloading 7.814MB
 212f0ec9b067 Downloading 239B
 212f0ec9b067 Downloading 1.324kB
 212f0ec9b067 Verifying Checksum 0B
 212f0ec9b067 Download complete 0B
 67ed6ac68c7a Downloading 10.89MB
 cb1bed33f075 Downloading 239B
 cb1bed33f075 Downloading 1.492kB
 cb1bed33f075 Verifying Checksum 0B
 cb1bed33f075 Download complete 0B
 bfc6e5f6009f Downloading 8.257MB
 67ed6ac68c7a Downloading 11.52MB
 bfc6e5f6009f Downloading 10.17MB
 2a9448089c82 Downloading 239B
 2a9448089c82 Downloading 2.07kB
 2a9448089c82 Verifying Checksum 0B
 2a9448089c82 Download complete 0B
 67ed6ac68c7a Downloading 12.45MB
 bfc6e5f6009f Downloading 10.91MB
 67ed6ac68c7a Downloading 13.07MB
 bfc6e5f6009f Downloading 11.35MB
 67ed6ac68c7a Downloading 14.01MB
 bfc6e5f6009f Downloading 11.8MB
 67ed6ac68c7a Downloading 14.32MB
 bfc6e5f6009f Downloading 12.09MB
 bfc6e5f6009f Downloading 12.39MB
 0aab46daad8b Downloading 537.8kB
 67ed6ac68c7a Downloading 14.94MB
 bfc6e5f6009f Downloading 13.42MB
 67ed6ac68c7a Downloading 15.88MB
 0aab46daad8b Downloading 2.151MB
 bfc6e5f6009f Verifying Checksum 0B
 bfc6e5f6009f Download complete 0B
 67ed6ac68c7a Downloading 16.81MB
 0aab46daad8b Downloading 3.223MB
 67ed6ac68c7a Downloading 17.43MB
 67ed6ac68c7a Downloading 18.05MB
 0aab46daad8b Downloading 4.29MB
 67ed6ac68c7a Downloading 18.68MB
 0aab46daad8b Downloading 4.826MB
 67ed6ac68c7a Downloading 19.3MB
 800e54f99bc8 Downloading 537kB
 0aab46daad8b Downloading 5.352MB
 67ed6ac68c7a Downloading 19.92MB
 800e54f99bc8 Downloading 1.071MB
 0aab46daad8b Downloading 5.89MB
 0aab46daad8b Downloading 6.423MB
 800e54f99bc8 Downloading 1.6MB
 67ed6ac68c7a Downloading 20.86MB
 0aab46daad8b Downloading 7.495MB
 67ed6ac68c7a Downloading 21.79MB
 0aab46daad8b Downloading 8.02MB
 800e54f99bc8 Downloading 2.136MB
 67ed6ac68c7a Downloading 22.1MB
 67ed6ac68c7a Downloading 23.04MB
 0aab46daad8b Downloading 9.073MB
 800e54f99bc8 Downloading 3.213MB
 67ed6ac68c7a Downloading 23.66MB
 0aab46daad8b Downloading 9.611MB
 67ed6ac68c7a Downloading 24.9MB
 67ed6ac68c7a Downloading 25.21MB
 800e54f99bc8 Downloading 4.273MB
 67ed6ac68c7a Downloading 25.53MB
 0aab46daad8b Downloading 10.67MB
 800e54f99bc8 Downloading 4.804MB
 67ed6ac68c7a Downloading 26.15MB
 0aab46daad8b Downloading 11.21MB
 67ed6ac68c7a Downloading 27.08MB
 800e54f99bc8 Downloading 5.874MB
 0aab46daad8b Downloading 11.74MB
 67ed6ac68c7a Downloading 27.39MB
 0aab46daad8b Downloading 12.28MB
 67ed6ac68c7a Downloading 27.7MB
 800e54f99bc8 Downloading 6.945MB
 0aab46daad8b Downloading 12.81MB
 67ed6ac68c7a Downloading 28.95MB
 800e54f99bc8 Downloading 8.012MB
 0aab46daad8b Downloading 13.35MB
 67ed6ac68c7a Downloading 29.57MB
 800e54f99bc8 Downloading 8.55MB
 0aab46daad8b Downloading 13.89MB
 67ed6ac68c7a Downloading 30.19MB
 800e54f99bc8 Downloading 9.09MB
 67ed6ac68c7a Downloading 30.82MB
 800e54f99bc8 Downloading 9.625MB
 0aab46daad8b Downloading 14.41MB
 67ed6ac68c7a Download complete 0B
 800e54f99bc8 Downloading 10.15MB
 67ed6ac68c7a Extracting 327.7kB
 0aab46daad8b Downloading 14.95MB
 ca2388ea23e9 Downloading 238B
 800e54f99bc8 Downloading 10.68MB
 67ed6ac68c7a Extracting 2.949MB
 0aab46daad8b Downloading 15.48MB
 ca2388ea23e9 Downloading 7.238kB
 ca2388ea23e9 Downloading 13.02kB
 ca2388ea23e9 Verifying Checksum 0B
 ca2388ea23e9 Download complete 0B
 67ed6ac68c7a Extracting 5.243MB
 800e54f99bc8 Downloading 11.74MB
 0aab46daad8b Downloading 16.01MB
 67ed6ac68c7a Extracting 8.847MB
 72a7b0c3cfe1 Downloading 1.637kB
 800e54f99bc8 Downloading 12.82MB
 67ed6ac68c7a Extracting 11.47MB
 0aab46daad8b Downloading 16.55MB
 72a7b0c3cfe1 Downloading 17.11kB
 67ed6ac68c7a Extracting 13.76MB
 800e54f99bc8 Downloading 13.88MB
 0aab46daad8b Downloading 17.08MB
 67ed6ac68c7a Extracting 17.69MB
 72a7b0c3cfe1 Downloading 68.91kB
 72a7b0c3cfe1 Verifying Checksum 0B
 72a7b0c3cfe1 Download complete 0B
 800e54f99bc8 Downloading 14.95MB
 67ed6ac68c7a Extracting 21.95MB
 0aab46daad8b Downloading 17.61MB
 800e54f99bc8 Downloading 16.03MB
 67ed6ac68c7a Extracting 24.9MB
 0aab46daad8b Downloading 18.14MB
 67ed6ac68c7a Extracting 27.53MB
 0aab46daad8b Downloading 18.68MB
 800e54f99bc8 Downloading 17.11MB
 67ed6ac68c7a Extracting 27.85MB
 800e54f99bc8 Downloading 18.18MB
 0aab46daad8b Downloading 19.75MB
 67ed6ac68c7a Extracting 29.82MB
 0aab46daad8b Downloading 20.28MB
 800e54f99bc8 Downloading 19.24MB
 67ed6ac68c7a Extracting 30.47MB
 0aab46daad8b Downloading 21.34MB
 800e54f99bc8 Downloading 20.31MB
 0aab46daad8b Downloading 21.88MB
 67ed6ac68c7a Extracting 30.8MB
 800e54f99bc8 Downloading 21.39MB
 67ed6ac68c7a Extracting 31.02MB
 0aab46daad8b Downloading 22.96MB
 800e54f99bc8 Downloading 22.44MB
 67ed6ac68c7a Pull complete 0B
 a016638a05ab Extracting 32.77kB
 a016638a05ab Extracting 898.9kB
 a016638a05ab Extracting 898.9kB
 a016638a05ab Pull complete 0B
 4f4fb700ef54 Extracting 32B
 4f4fb700ef54 Extracting 32B
 4f4fb700ef54 Pull complete 0B
 03a93f61d5bc Extracting 239B
 03a93f61d5bc Extracting 239B
 800e54f99bc8 Downloading 22.98MB
 0aab46daad8b Downloading 24.03MB
 03a93f61d5bc Pull complete 0B
 bfc6e5f6009f Extracting 163.8kB
 800e54f99bc8 Downloading 23.51MB
 0aab46daad8b Downloading 25.1MB
 bfc6e5f6009f Extracting 2.294MB
 800e54f99bc8 Downloading 24.58MB
 bfc6e5f6009f Extracting 3.768MB
 0aab46daad8b Downloading 26.16MB
 bfc6e5f6009f Extracting 8.52MB
 800e54f99bc8 Downloading 25.11MB
 bfc6e5f6009f Extracting 12.94MB
 0aab46daad8b Downloading 27.24MB
 800e54f99bc8 Downloading 26.18MB
 bfc6e5f6009f Extracting 14.02MB
 800e54f99bc8 Downloading 27.24MB
 0aab46daad8b Downloading 28.31MB
 bfc6e5f6009f Pull complete 0B
 26a8f088c268 Extracting 4.697kB
 26a8f088c268 Extracting 4.697kB
 26a8f088c268 Pull complete 0B
 bb8a18597d0f Extracting 687B
 bb8a18597d0f Extracting 687B
 bb8a18597d0f Pull complete 0B
 25bba7788f4f Extracting 603B
 25bba7788f4f Extracting 603B
 25bba7788f4f Pull complete 0B
 8d5cb9b58f57 Extracting 5.11kB
 8d5cb9b58f57 Extracting 5.11kB
 8d5cb9b58f57 Pull complete 0B
 7b4ff975677c Extracting 32.77kB
 7b4ff975677c Extracting 270.7kB
 7b4ff975677c Extracting 270.7kB
 7b4ff975677c Pull complete 0B
 87126bef2d60 Extracting 227B
 87126bef2d60 Extracting 227B
 87126bef2d60 Pull complete 0B
 800e54f99bc8 Downloading 28.32MB
 0aab46daad8b Downloading 29.37MB
 212f0ec9b067 Extracting 1.324kB
 212f0ec9b067 Extracting 1.324kB
 212f0ec9b067 Pull complete 0B
 cb1bed33f075 Extracting 1.492kB
 cb1bed33f075 Extracting 1.492kB
 cb1bed33f075 Pull complete 0B
 2a9448089c82 Extracting 2.07kB
 2a9448089c82 Extracting 2.07kB
 2a9448089c82 Pull complete 0B
 800e54f99bc8 Downloading 29.38MB
 0aab46daad8b Downloading 30.43MB
 800e54f99bc8 Downloading 29.92MB
 0aab46daad8b Downloading 31.51MB
 800e54f99bc8 Downloading 30.45MB
 0aab46daad8b Downloading 32.58MB
 800e54f99bc8 Downloading 31.52MB
 0aab46daad8b Downloading 33.11MB
 0aab46daad8b Downloading 34.17MB
 800e54f99bc8 Downloading 33.13MB
 0aab46daad8b Downloading 34.7MB
 800e54f99bc8 Downloading 34.2MB
 800e54f99bc8 Downloading 35.26MB
 0aab46daad8b Downloading 36.3MB
 800e54f99bc8 Downloading 36.34MB
 0aab46daad8b Downloading 37.36MB
 800e54f99bc8 Downloading 36.86MB
 0aab46daad8b Downloading 37.9MB
 800e54f99bc8 Downloading 37.93MB
 0aab46daad8b Downloading 38.98MB
 800e54f99bc8 Downloading 39MB
 0aab46daad8b Downloading 40.06MB
 0aab46daad8b Downloading 40.6MB
 800e54f99bc8 Downloading 40.07MB
 0aab46daad8b Downloading 41.14MB
 800e54f99bc8 Downloading 41.15MB
 0aab46daad8b Downloading 42.2MB
 800e54f99bc8 Downloading 41.68MB
 800e54f99bc8 Downloading 42.74MB
 0aab46daad8b Downloading 43.27MB
 800e54f99bc8 Downloading 43.28MB
 0aab46daad8b Downloading 43.8MB
 800e54f99bc8 Downloading 44.36MB
 0aab46daad8b Downloading 44.88MB
 800e54f99bc8 Downloading 44.88MB
 0aab46daad8b Downloading 45.94MB
 800e54f99bc8 Downloading 45.95MB
 0aab46daad8b Downloading 46.47MB
 800e54f99bc8 Downloading 46.48MB
 0aab46daad8b Downloading 48.09MB
 800e54f99bc8 Downloading 47.01MB
 800e54f99bc8 Downloading 48.08MB
 0aab46daad8b Downloading 49.15MB
 0aab46daad8b Downloading 49.68MB
 800e54f99bc8 Downloading 49.14MB
 0aab46daad8b Downloading 50.21MB
 800e54f99bc8 Downloading 50.2MB
 0aab46daad8b Downloading 51.83MB
 800e54f99bc8 Downloading 51.25MB
 0aab46daad8b Downloading 52.37MB
 800e54f99bc8 Downloading 52.31MB
 0aab46daad8b Downloading 53.43MB
 0aab46daad8b Downloading 53.97MB
 800e54f99bc8 Downloading 53.38MB
 0aab46daad8b Downloading 55.03MB
 800e54f99bc8 Downloading 54.99MB
 0aab46daad8b Downloading 56.1MB
 800e54f99bc8 Downloading 56.05MB
 0aab46daad8b Downloading 57.16MB
 800e54f99bc8 Downloading 56.58MB
 0aab46daad8b Downloading 58.24MB
 800e54f99bc8 Downloading 57.66MB
 0aab46daad8b Downloading 59.32MB
 800e54f99bc8 Downloading 58.19MB
 0aab46daad8b Downloading 60.39MB
 800e54f99bc8 Downloading 59.78MB
 0aab46daad8b Downloading 60.92MB
 800e54f99bc8 Downloading 60.32MB
 0aab46daad8b Downloading 61.98MB
 800e54f99bc8 Downloading 60.84MB
 800e54f99bc8 Downloading 61.92MB
 0aab46daad8b Downloading 63.04MB
 800e54f99bc8 Downloading 62.99MB
 0aab46daad8b Downloading 64.1MB
 800e54f99bc8 Downloading 63.53MB
 0aab46daad8b Downloading 65.16MB
 800e54f99bc8 Downloading 64.6MB
 0aab46daad8b Downloading 66.24MB
 800e54f99bc8 Downloading 65.67MB
 0aab46daad8b Downloading 66.76MB
 800e54f99bc8 Downloading 66.21MB
 0aab46daad8b Downloading 67.83MB
 800e54f99bc8 Downloading 67.29MB
 0aab46daad8b Downloading 68.37MB
 0aab46daad8b Downloading 69.43MB
 800e54f99bc8 Downloading 68.36MB
 800e54f99bc8 Downloading 69.42MB
 0aab46daad8b Downloading 70.5MB
 0aab46daad8b Downloading 71.04MB
 800e54f99bc8 Downloading 70.49MB
 800e54f99bc8 Downloading 71.03MB
 0aab46daad8b Downloading 72.11MB
 0aab46daad8b Downloading 72.64MB
 0aab46daad8b Downloading 73.71MB
 800e54f99bc8 Downloading 71.56MB
 0aab46daad8b Downloading 74.78MB
 0aab46daad8b Downloading 75.32MB
 800e54f99bc8 Downloading 72.64MB
 0aab46daad8b Downloading 76.39MB
 0aab46daad8b Downloading 76.93MB
 800e54f99bc8 Downloading 73.71MB
 0aab46daad8b Downloading 77.46MB
 800e54f99bc8 Downloading 74.78MB
 0aab46daad8b Downloading 78.53MB
 800e54f99bc8 Downloading 75.32MB
 800e54f99bc8 Downloading 76.38MB
 0aab46daad8b Downloading 80.14MB
 800e54f99bc8 Downloading 77.44MB
 800e54f99bc8 Downloading 78.5MB
 0aab46daad8b Downloading 80.68MB
 800e54f99bc8 Downloading 79.57MB
 800e54f99bc8 Downloading 80.1MB
 0aab46daad8b Downloading 81.74MB
 800e54f99bc8 Downloading 80.63MB
 0aab46daad8b Downloading 82.82MB
 800e54f99bc8 Downloading 82.22MB
 800e54f99bc8 Downloading 82.75MB
 0aab46daad8b Downloading 83.36MB
 800e54f99bc8 Downloading 83.29MB
 0aab46daad8b Downloading 85.51MB
 0aab46daad8b Downloading 86.57MB
 800e54f99bc8 Downloading 85.43MB
 0aab46daad8b Downloading 87.63MB
 800e54f99bc8 Downloading 86.49MB
 0aab46daad8b Downloading 88.16MB
 0aab46daad8b Downloading 88.7MB
 800e54f99bc8 Downloading 87.57MB
 0aab46daad8b Downloading 89.76MB
 800e54f99bc8 Downloading 88.64MB
 0aab46daad8b Downloading 90.84MB
 800e54f99bc8 Downloading 89.7MB
 0aab46daad8b Downloading 91.9MB
 800e54f99bc8 Downloading 90.78MB
 0aab46daad8b Downloading 92.98MB
 800e54f99bc8 Downloading 91.84MB
 0aab46daad8b Downloading 94.04MB
 800e54f99bc8 Downloading 92.91MB
 0aab46daad8b Downloading 94.58MB
 800e54f99bc8 Downloading 93.98MB
 0aab46daad8b Downloading 95.66MB
 800e54f99bc8 Downloading 95.05MB
 0aab46daad8b Downloading 96.74MB
 0aab46daad8b Downloading 97.27MB
 800e54f99bc8 Downloading 96.12MB
 0aab46daad8b Downloading 98.34MB
 800e54f99bc8 Downloading 97.19MB
 0aab46daad8b Downloading 99.41MB
 800e54f99bc8 Downloading 98.26MB
 0aab46daad8b Downloading 100.5MB
 800e54f99bc8 Downloading 99.32MB
 0aab46daad8b Downloading 101.5MB
 800e54f99bc8 Downloading 100.4MB
 800e54f99bc8 Downloading 100.9MB
 0aab46daad8b Downloading 102.6MB
 800e54f99bc8 Downloading 101.5MB
 0aab46daad8b Downloading 103.1MB
 0aab46daad8b Downloading 104.2MB
 800e54f99bc8 Downloading 102.5MB
 0aab46daad8b Downloading 104.8MB
 800e54f99bc8 Downloading 103.6MB
 0aab46daad8b Downloading 105.8MB
 0aab46daad8b Downloading 106.9MB
 800e54f99bc8 Downloading 104.7MB
 0aab46daad8b Downloading 107.4MB
 800e54f99bc8 Downloading 106.3MB
 0aab46daad8b Downloading 108.5MB
 800e54f99bc8 Downloading 106.8MB
 0aab46daad8b Downloading 109.6MB
 800e54f99bc8 Downloading 107.9MB
 800e54f99bc8 Downloading 108.9MB
 0aab46daad8b Downloading 110.6MB
 800e54f99bc8 Downloading 110MB
 0aab46daad8b Downloading 111.7MB
 0aab46daad8b Downloading 112.8MB
 800e54f99bc8 Downloading 111.6MB
 0aab46daad8b Downloading 113.3MB
 800e54f99bc8 Downloading 112.2MB
 0aab46daad8b Downloading 114.4MB
 800e54f99bc8 Downloading 113.2MB
 800e54f99bc8 Downloading 114.3MB
 0aab46daad8b Downloading 115.4MB
 800e54f99bc8 Downloading 114.8MB
 0aab46daad8b Downloading 116MB
 800e54f99bc8 Downloading 115.9MB
 0aab46daad8b Downloading 117MB
 0aab46daad8b Downloading 118.1MB
 800e54f99bc8 Downloading 117MB
 0aab46daad8b Downloading 119.2MB
 800e54f99bc8 Downloading 118.6MB
 0aab46daad8b Downloading 120.3MB
 800e54f99bc8 Downloading 119.6MB
 0aab46daad8b Downloading 120.8MB
 800e54f99bc8 Downloading 120.2MB
 0aab46daad8b Downloading 121.9MB
 800e54f99bc8 Downloading 121.2MB
 0aab46daad8b Downloading 122.4MB
 800e54f99bc8 Downloading 122.3MB
 0aab46daad8b Downloading 123.5MB
 0aab46daad8b Downloading 124MB
 800e54f99bc8 Downloading 123.4MB
 0aab46daad8b Downloading 125MB
 800e54f99bc8 Downloading 124.4MB
 0aab46daad8b Downloading 126.1MB
 800e54f99bc8 Downloading 125.5MB
 0aab46daad8b Downloading 127.2MB
 800e54f99bc8 Downloading 126.5MB
 0aab46daad8b Downloading 127.7MB
 800e54f99bc8 Downloading 127.1MB
 0aab46daad8b Downloading 128.8MB
 800e54f99bc8 Downloading 128.1MB
 0aab46daad8b Downloading 129.3MB
 800e54f99bc8 Downloading 129.2MB
 0aab46daad8b Downloading 130.4MB
 0aab46daad8b Downloading 130.9MB
 800e54f99bc8 Downloading 129.7MB
 800e54f99bc8 Downloading 131.3MB
 0aab46daad8b Downloading 132MB
 800e54f99bc8 Downloading 131.9MB
 0aab46daad8b Downloading 133.1MB
 800e54f99bc8 Downloading 132.4MB
 800e54f99bc8 Downloading 132.9MB
 0aab46daad8b Downloading 133.6MB
 800e54f99bc8 Downloading 134MB
 0aab46daad8b Downloading 135.2MB
 800e54f99bc8 Downloading 134.5MB
 0aab46daad8b Downloading 136.3MB
 800e54f99bc8 Downloading 135.6MB
 0aab46daad8b Downloading 137.4MB
 800e54f99bc8 Downloading 136.1MB
 800e54f99bc8 Downloading 137.2MB
 0aab46daad8b Downloading 138.4MB
 800e54f99bc8 Downloading 137.7MB
 0aab46daad8b Downloading 139.5MB
 800e54f99bc8 Downloading 138.8MB
 0aab46daad8b Downloading 140MB
 800e54f99bc8 Downloading 139.9MB
 0aab46daad8b Downloading 141.1MB
 800e54f99bc8 Downloading 140.9MB
 0aab46daad8b Downloading 142.2MB
 800e54f99bc8 Downloading 142MB
 0aab46daad8b Downloading 143.2MB
 800e54f99bc8 Downloading 143.1MB
 0aab46daad8b Downloading 144.3MB
 800e54f99bc8 Downloading 144.1MB
 0aab46daad8b Downloading 145.4MB
 800e54f99bc8 Downloading 145.2MB
 0aab46daad8b Downloading 145.9MB
 800e54f99bc8 Downloading 145.7MB
 0aab46daad8b Downloading 147MB
 800e54f99bc8 Downloading 146.8MB
 0aab46daad8b Downloading 148MB
 800e54f99bc8 Downloading 147.9MB
 0aab46daad8b Downloading 149.1MB
 800e54f99bc8 Downloading 149MB
 0aab46daad8b Downloading 149.6MB
 0aab46daad8b Downloading 150.7MB
 800e54f99bc8 Downloading 150.6MB
 800e54f99bc8 Downloading 151.1MB
 0aab46daad8b Downloading 151.8MB
 800e54f99bc8 Downloading 152.2MB
 0aab46daad8b Downloading 152.8MB
 800e54f99bc8 Downloading 153.2MB
 0aab46daad8b Downloading 153.9MB
 800e54f99bc8 Downloading 154.3MB
 800e54f99bc8 Downloading 154.8MB
 0aab46daad8b Downloading 155MB
 800e54f99bc8 Downloading 155.4MB
 0aab46daad8b Downloading 156MB
 0aab46daad8b Downloading 156.6MB
 800e54f99bc8 Downloading 157MB
 0aab46daad8b Downloading 157.1MB
 0aab46daad8b Downloading 157.6MB
 800e54f99bc8 Downloading 158MB
 0aab46daad8b Downloading 158.7MB
 800e54f99bc8 Downloading 159.1MB
 0aab46daad8b Downloading 159.8MB
 800e54f99bc8 Downloading 160.2MB
 800e54f99bc8 Downloading 160.7MB
 0aab46daad8b Downloading 160.8MB
 800e54f99bc8 Downloading 161.8MB
 0aab46daad8b Downloading 161.4MB
 0aab46daad8b Downloading 162.4MB
 800e54f99bc8 Downloading 162.8MB
 800e54f99bc8 Downloading 163.9MB
 0aab46daad8b Downloading 163.5MB
 800e54f99bc8 Downloading 164.4MB
 0aab46daad8b Downloading 164.6MB
 800e54f99bc8 Downloading 165.5MB
 0aab46daad8b Downloading 165.1MB
 800e54f99bc8 Downloading 166MB
 0aab46daad8b Downloading 166.2MB
 800e54f99bc8 Downloading 167.1MB
 0aab46daad8b Downloading 167.2MB
 800e54f99bc8 Downloading 168.2MB
 0aab46daad8b Downloading 167.8MB
 800e54f99bc8 Downloading 169.2MB
 0aab46daad8b Downloading 168.8MB
 800e54f99bc8 Downloading 169.8MB
 0aab46daad8b Downloading 169.4MB
 800e54f99bc8 Downloading 170.8MB
 800e54f99bc8 Downloading 171.4MB
 0aab46daad8b Downloading 170.4MB
 0aab46daad8b Downloading 171.5MB
 800e54f99bc8 Downloading 172.4MB
 0aab46daad8b Downloading 172MB
 800e54f99bc8 Downloading 173.5MB
 0aab46daad8b Downloading 173.1MB
 800e54f99bc8 Downloading 174.1MB
 0aab46daad8b Downloading 173.6MB
 800e54f99bc8 Downloading 175.1MB
 800e54f99bc8 Downloading 175.7MB
 0aab46daad8b Downloading 174.7MB
 800e54f99bc8 Downloading 176.7MB
 0aab46daad8b Downloading 175.7MB
 800e54f99bc8 Downloading 177.3MB
 0aab46daad8b Downloading 176.8MB
 800e54f99bc8 Downloading 177.8MB
 800e54f99bc8 Downloading 178.9MB
 0aab46daad8b Downloading 177.9MB
 0aab46daad8b Downloading 178.4MB
 800e54f99bc8 Downloading 179.9MB
 0aab46daad8b Downloading 179.5MB
 800e54f99bc8 Downloading 181MB
 800e54f99bc8 Downloading 181.5MB
 0aab46daad8b Downloading 180.6MB
 800e54f99bc8 Downloading 182.6MB
 0aab46daad8b Downloading 181.6MB
 800e54f99bc8 Downloading 183.7MB
 0aab46daad8b Downloading 182.7MB
 800e54f99bc8 Downloading 184.2MB
 0aab46daad8b Downloading 183.8MB
 800e54f99bc8 Downloading 185.3MB
 0aab46daad8b Downloading 184.8MB
 800e54f99bc8 Downloading 186.3MB
 0aab46daad8b Downloading 185.4MB
 0aab46daad8b Downloading 186.4MB
 800e54f99bc8 Downloading 187.4MB
 0aab46daad8b Downloading 187MB
 800e54f99bc8 Downloading 188.5MB
 0aab46daad8b Downloading 188MB
 800e54f99bc8 Downloading 189.5MB
 0aab46daad8b Downloading 189.1MB
 800e54f99bc8 Downloading 190.1MB
 0aab46daad8b Downloading 190.2MB
 800e54f99bc8 Downloading 191.1MB
 0aab46daad8b Downloading 190.7MB
 800e54f99bc8 Downloading 192.2MB
 0aab46daad8b Downloading 191.8MB
 0aab46daad8b Downloading 192.3MB
 800e54f99bc8 Downloading 193.3MB
 800e54f99bc8 Downloading 193.8MB
 0aab46daad8b Downloading 193.4MB
 800e54f99bc8 Downloading 194.9MB
 0aab46daad8b Downloading 194.4MB
 800e54f99bc8 Downloading 195.9MB
 800e54f99bc8 Downloading 196.5MB
 0aab46daad8b Downloading 195.5MB
 0aab46daad8b Verifying Checksum 0B
 0aab46daad8b Download complete 0B
 800e54f99bc8 Downloading 197.5MB
 800e54f99bc8 Downloading 198.6MB
 0aab46daad8b Extracting 557.1kB
 800e54f99bc8 Downloading 199.7MB
 0aab46daad8b Extracting 7.799MB
 800e54f99bc8 Downloading 200.7MB
 0aab46daad8b Extracting 11.7MB
 800e54f99bc8 Downloading 201.8MB
 0aab46daad8b Extracting 16.15MB
 800e54f99bc8 Downloading 202.9MB
 0aab46daad8b Extracting 20.61MB
 800e54f99bc8 Downloading 204.5MB
 0aab46daad8b Extracting 24.51MB
 0aab46daad8b Extracting 28.97MB
 800e54f99bc8 Downloading 206.1MB
 0aab46daad8b Extracting 32.87MB
 800e54f99bc8 Downloading 207.7MB
 0aab46daad8b Extracting 36.21MB
 800e54f99bc8 Downloading 209.3MB
 0aab46daad8b Extracting 41.22MB
 800e54f99bc8 Downloading 210.4MB
 0aab46daad8b Extracting 44.01MB
 800e54f99bc8 Downloading 212MB
 0aab46daad8b Extracting 47.35MB
 0aab46daad8b Extracting 51.25MB
 800e54f99bc8 Downloading 213.6MB
 0aab46daad8b Extracting 54.03MB
 800e54f99bc8 Downloading 215.2MB
 0aab46daad8b Extracting 60.16MB
 800e54f99bc8 Downloading 217.3MB
 0aab46daad8b Extracting 64.06MB
 800e54f99bc8 Downloading 218.4MB
 0aab46daad8b Extracting 65.73MB
 800e54f99bc8 Downloading 220MB
 0aab46daad8b Extracting 69.07MB
 800e54f99bc8 Downloading 221MB
 0aab46daad8b Extracting 70.75MB
 0aab46daad8b Extracting 73.53MB
 800e54f99bc8 Downloading 222.7MB
 0aab46daad8b Extracting 75.76MB
 800e54f99bc8 Downloading 224.8MB
 0aab46daad8b Extracting 77.99MB
 800e54f99bc8 Downloading 226.9MB
 0aab46daad8b Extracting 80.22MB
 800e54f99bc8 Downloading 228.5MB
 0aab46daad8b Extracting 83MB
 800e54f99bc8 Downloading 230.1MB
 0aab46daad8b Extracting 85.79MB
 800e54f99bc8 Downloading 231.7MB
 0aab46daad8b Extracting 88.57MB
 0aab46daad8b Extracting 91.36MB
 800e54f99bc8 Downloading 232.8MB
 0aab46daad8b Extracting 93.59MB
 800e54f99bc8 Downloading 234.4MB
 0aab46daad8b Extracting 100.3MB
 0aab46daad8b Extracting 106.4MB
 800e54f99bc8 Downloading 236.5MB
 0aab46daad8b Extracting 113.1MB
 800e54f99bc8 Downloading 238.7MB
 0aab46daad8b Extracting 118.1MB
 0aab46daad8b Extracting 124.2MB
 800e54f99bc8 Downloading 240.8MB
 800e54f99bc8 Downloading 241.3MB
 0aab46daad8b Extracting 129.8MB
 0aab46daad8b Extracting 136.5MB
 800e54f99bc8 Downloading 243.5MB
 800e54f99bc8 Downloading 245.1MB
 0aab46daad8b Extracting 142.6MB
 800e54f99bc8 Downloading 246.7MB
 0aab46daad8b Extracting 143.2MB
 800e54f99bc8 Downloading 247.8MB
 0aab46daad8b Extracting 144.8MB
 800e54f99bc8 Downloading 249.9MB
 0aab46daad8b Extracting 146.5MB
 800e54f99bc8 Downloading 251.5MB
 0aab46daad8b Extracting 148.2MB
 0aab46daad8b Extracting 150.4MB
 800e54f99bc8 Downloading 252.6MB
 0aab46daad8b Extracting 152.6MB
 800e54f99bc8 Downloading 254.2MB
 0aab46daad8b Extracting 153.7MB
 0aab46daad8b Extracting 155.4MB
 800e54f99bc8 Downloading 255.8MB
 0aab46daad8b Extracting 157.6MB
 800e54f99bc8 Downloading 258.4MB
 0aab46daad8b Extracting 159.9MB
 800e54f99bc8 Downloading 260MB
 0aab46daad8b Extracting 162.7MB
 800e54f99bc8 Downloading 261.7MB
 0aab46daad8b Extracting 164.3MB
 800e54f99bc8 Downloading 262.7MB
 0aab46daad8b Extracting 167.1MB
 800e54f99bc8 Downloading 264.9MB
 0aab46daad8b Extracting 169.3MB
 800e54f99bc8 Downloading 265.4MB
 0aab46daad8b Extracting 172.7MB
 800e54f99bc8 Downloading 267.6MB
 0aab46daad8b Extracting 175.5MB
 0aab46daad8b Extracting 178.8MB
 800e54f99bc8 Downloading 269.2MB
 0aab46daad8b Extracting 182.2MB
 800e54f99bc8 Downloading 270.8MB
 0aab46daad8b Extracting 183.8MB
 800e54f99bc8 Downloading 272.4MB
 0aab46daad8b Extracting 186.1MB
 800e54f99bc8 Downloading 274MB
 0aab46daad8b Extracting 188.8MB
 0aab46daad8b Extracting 190.5MB
 800e54f99bc8 Downloading 275.6MB
 0aab46daad8b Extracting 193.3MB
 800e54f99bc8 Downloading 277.2MB
 0aab46daad8b Extracting 195.9MB
 0aab46daad8b Pull complete 0B
 800e54f99bc8 Downloading 277.7MB
 800e54f99bc8 Downloading 279.9MB
 800e54f99bc8 Downloading 281.5MB
 800e54f99bc8 Downloading 282.5MB
 800e54f99bc8 Downloading 284.1MB
 800e54f99bc8 Downloading 286.3MB
 800e54f99bc8 Downloading 286.8MB
 800e54f99bc8 Downloading 288.4MB
 800e54f99bc8 Downloading 290MB
 800e54f99bc8 Downloading 291.1MB
 800e54f99bc8 Downloading 293.8MB
 800e54f99bc8 Downloading 295.4MB
 800e54f99bc8 Downloading 297MB
 800e54f99bc8 Downloading 299.7MB
 800e54f99bc8 Downloading 300.7MB
 800e54f99bc8 Downloading 301.8MB
 800e54f99bc8 Downloading 302.8MB
 800e54f99bc8 Downloading 303.9MB
 800e54f99bc8 Downloading 305.5MB
 800e54f99bc8 Downloading 306.6MB
 800e54f99bc8 Downloading 307.6MB
 800e54f99bc8 Downloading 309.2MB
 800e54f99bc8 Downloading 310.8MB
 800e54f99bc8 Downloading 312.4MB
 800e54f99bc8 Downloading 314MB
 800e54f99bc8 Downloading 315.1MB
 800e54f99bc8 Downloading 316.7MB
 800e54f99bc8 Downloading 318.3MB
 800e54f99bc8 Downloading 319.4MB
 800e54f99bc8 Downloading 320.4MB
 800e54f99bc8 Downloading 322MB
 800e54f99bc8 Downloading 323.6MB
 800e54f99bc8 Downloading 325.2MB
 800e54f99bc8 Downloading 326.3MB
 800e54f99bc8 Downloading 327.9MB
 800e54f99bc8 Downloading 329MB
 800e54f99bc8 Downloading 331.1MB
 800e54f99bc8 Downloading 332.7MB
 800e54f99bc8 Downloading 333.8MB
 800e54f99bc8 Downloading 335.4MB
 800e54f99bc8 Downloading 337MB
 800e54f99bc8 Downloading 338.1MB
 800e54f99bc8 Downloading 339.7MB
 800e54f99bc8 Downloading 340.7MB
 800e54f99bc8 Downloading 342.3MB
 800e54f99bc8 Downloading 343.9MB
 800e54f99bc8 Downloading 345.5MB
 800e54f99bc8 Downloading 346.6MB
 800e54f99bc8 Downloading 348.2MB
 800e54f99bc8 Downloading 349.8MB
 800e54f99bc8 Downloading 351.4MB
 800e54f99bc8 Downloading 353MB
 800e54f99bc8 Downloading 354.6MB
 800e54f99bc8 Downloading 356.2MB
 800e54f99bc8 Downloading 357.8MB
 800e54f99bc8 Downloading 359.4MB
 800e54f99bc8 Downloading 360.5MB
 800e54f99bc8 Downloading 362.1MB
 800e54f99bc8 Downloading 363.7MB
 800e54f99bc8 Downloading 365.3MB
 800e54f99bc8 Downloading 366.9MB
 800e54f99bc8 Downloading 367.9MB
 800e54f99bc8 Downloading 369.5MB
 800e54f99bc8 Downloading 370.6MB
 800e54f99bc8 Downloading 372.8MB
 800e54f99bc8 Downloading 374.4MB
 800e54f99bc8 Downloading 376.5MB
 800e54f99bc8 Downloading 377.6MB
 800e54f99bc8 Downloading 378.1MB
 800e54f99bc8 Downloading 380.8MB
 800e54f99bc8 Downloading 382.4MB
 800e54f99bc8 Downloading 384MB
 800e54f99bc8 Downloading 385.6MB
 800e54f99bc8 Downloading 387.2MB
 800e54f99bc8 Downloading 388.2MB
 800e54f99bc8 Downloading 390.4MB
 800e54f99bc8 Downloading 391.4MB
 800e54f99bc8 Downloading 392.5MB
 800e54f99bc8 Downloading 393.6MB
 800e54f99bc8 Downloading 395.7MB
 800e54f99bc8 Downloading 396.2MB
 800e54f99bc8 Downloading 398.9MB
 800e54f99bc8 Downloading 400.5MB
 800e54f99bc8 Downloading 401.6MB
 800e54f99bc8 Downloading 403.2MB
 800e54f99bc8 Downloading 404.8MB
 800e54f99bc8 Downloading 405.8MB
 800e54f99bc8 Downloading 407.4MB
 800e54f99bc8 Downloading 409MB
 800e54f99bc8 Downloading 410.7MB
 800e54f99bc8 Downloading 411.7MB
 800e54f99bc8 Downloading 413.8MB
 800e54f99bc8 Downloading 415.4MB
 800e54f99bc8 Downloading 416.5MB
 800e54f99bc8 Downloading 417.6MB
 800e54f99bc8 Downloading 419.2MB
 800e54f99bc8 Downloading 420.8MB
 800e54f99bc8 Downloading 422.4MB
 800e54f99bc8 Downloading 424MB
 800e54f99bc8 Downloading 426.6MB
 800e54f99bc8 Downloading 428.3MB
 800e54f99bc8 Downloading 429.9MB
 800e54f99bc8 Downloading 431.5MB
 800e54f99bc8 Downloading 433.1MB
 800e54f99bc8 Downloading 434.1MB
 800e54f99bc8 Downloading 435.7MB
 800e54f99bc8 Downloading 437.3MB
 800e54f99bc8 Downloading 439.5MB
 800e54f99bc8 Downloading 441.1MB
 800e54f99bc8 Downloading 443.2MB
 800e54f99bc8 Downloading 444.8MB
 800e54f99bc8 Downloading 445.9MB
 800e54f99bc8 Downloading 447.5MB
 800e54f99bc8 Downloading 449.6MB
 800e54f99bc8 Downloading 450.7MB
 800e54f99bc8 Downloading 452.8MB
 800e54f99bc8 Downloading 453.9MB
 800e54f99bc8 Downloading 455MB
 800e54f99bc8 Downloading 457.1MB
 800e54f99bc8 Downloading 458.2MB
 800e54f99bc8 Downloading 459.8MB
 800e54f99bc8 Downloading 460.8MB
 800e54f99bc8 Downloading 462.4MB
 800e54f99bc8 Downloading 464MB
 800e54f99bc8 Downloading 465.6MB
 800e54f99bc8 Downloading 467.2MB
 800e54f99bc8 Downloading 468.8MB
 800e54f99bc8 Downloading 470.4MB
 800e54f99bc8 Downloading 472MB
 800e54f99bc8 Downloading 473.6MB
 800e54f99bc8 Downloading 475.2MB
 800e54f99bc8 Downloading 476.8MB
 800e54f99bc8 Downloading 477.9MB
 800e54f99bc8 Downloading 479.5MB
 800e54f99bc8 Downloading 481.1MB
 800e54f99bc8 Downloading 482.7MB
 800e54f99bc8 Downloading 484.3MB
 800e54f99bc8 Downloading 485.3MB
 800e54f99bc8 Downloading 487.5MB
 800e54f99bc8 Downloading 489.1MB
 800e54f99bc8 Downloading 490.2MB
 800e54f99bc8 Downloading 491.8MB
 800e54f99bc8 Downloading 493.9MB
 800e54f99bc8 Downloading 494.9MB
 800e54f99bc8 Downloading 496.5MB
 800e54f99bc8 Downloading 498.7MB
 800e54f99bc8 Downloading 499.8MB
 800e54f99bc8 Downloading 501.4MB
 800e54f99bc8 Downloading 501.9MB
 800e54f99bc8 Downloading 503.5MB
 800e54f99bc8 Downloading 504.6MB
 800e54f99bc8 Downloading 506.1MB
 800e54f99bc8 Downloading 507.2MB
 800e54f99bc8 Downloading 508.8MB
 800e54f99bc8 Downloading 510.4MB
 800e54f99bc8 Downloading 512MB
 800e54f99bc8 Downloading 513.6MB
 800e54f99bc8 Downloading 515.2MB
 800e54f99bc8 Downloading 516.8MB
 800e54f99bc8 Downloading 518.9MB
 800e54f99bc8 Downloading 520MB
 800e54f99bc8 Downloading 521.1MB
 800e54f99bc8 Downloading 523.7MB
 800e54f99bc8 Downloading 525.3MB
 800e54f99bc8 Downloading 526.9MB
 800e54f99bc8 Downloading 528.6MB
 800e54f99bc8 Downloading 530.2MB
 800e54f99bc8 Downloading 532.3MB
 800e54f99bc8 Downloading 533.9MB
 800e54f99bc8 Downloading 535.5MB
 800e54f99bc8 Downloading 537.1MB
 800e54f99bc8 Downloading 538.7MB
 800e54f99bc8 Downloading 540.3MB
 800e54f99bc8 Downloading 541.3MB
 800e54f99bc8 Downloading 543.4MB
 800e54f99bc8 Downloading 544.5MB
 800e54f99bc8 Downloading 546.1MB
 800e54f99bc8 Downloading 548.2MB
 800e54f99bc8 Downloading 549.9MB
 800e54f99bc8 Downloading 551.5MB
 800e54f99bc8 Downloading 553.1MB
 800e54f99bc8 Downloading 554.7MB
 800e54f99bc8 Downloading 555.7MB
 800e54f99bc8 Downloading 557.9MB
 800e54f99bc8 Downloading 559.5MB
 800e54f99bc8 Downloading 561.1MB
 800e54f99bc8 Downloading 561.6MB
 800e54f99bc8 Downloading 563.7MB
 800e54f99bc8 Downloading 564.8MB
 800e54f99bc8 Downloading 566.4MB
 800e54f99bc8 Downloading 566.9MB
 800e54f99bc8 Downloading 569.6MB
 800e54f99bc8 Downloading 571.2MB
 800e54f99bc8 Downloading 572.3MB
 800e54f99bc8 Downloading 573.9MB
 800e54f99bc8 Downloading 575.5MB
 800e54f99bc8 Downloading 577.6MB
 800e54f99bc8 Downloading 578.7MB
 800e54f99bc8 Downloading 580.8MB
 800e54f99bc8 Downloading 582.4MB
 800e54f99bc8 Downloading 584MB
 800e54f99bc8 Downloading 585.1MB
 800e54f99bc8 Downloading 585.6MB
 800e54f99bc8 Downloading 586.1MB
 800e54f99bc8 Downloading 589.3MB
 800e54f99bc8 Downloading 590.9MB
 800e54f99bc8 Downloading 591.4MB
 800e54f99bc8 Downloading 594.1MB
 800e54f99bc8 Downloading 595.7MB
 800e54f99bc8 Downloading 596.8MB
 800e54f99bc8 Downloading 598.4MB
 800e54f99bc8 Downloading 599.5MB
 800e54f99bc8 Downloading 601.6MB
 800e54f99bc8 Downloading 603.2MB
 800e54f99bc8 Downloading 604.2MB
 800e54f99bc8 Downloading 605.3MB
 800e54f99bc8 Downloading 607.4MB
 800e54f99bc8 Downloading 609MB
 800e54f99bc8 Downloading 610.1MB
 800e54f99bc8 Downloading 612.2MB
 800e54f99bc8 Downloading 613.3MB
 800e54f99bc8 Downloading 614.9MB
 800e54f99bc8 Downloading 616.5MB
 800e54f99bc8 Downloading 618.6MB
 800e54f99bc8 Downloading 620.2MB
 800e54f99bc8 Downloading 622.3MB
 800e54f99bc8 Downloading 623.4MB
 800e54f99bc8 Downloading 625.6MB
 800e54f99bc8 Downloading 627.7MB
 800e54f99bc8 Downloading 629.8MB
 800e54f99bc8 Downloading 630.9MB
 800e54f99bc8 Downloading 633MB
 800e54f99bc8 Downloading 634.6MB
 800e54f99bc8 Downloading 635.2MB
 800e54f99bc8 Downloading 637.8MB
 800e54f99bc8 Downloading 638.4MB
 800e54f99bc8 Downloading 640.5MB
 800e54f99bc8 Downloading 642.1MB
 800e54f99bc8 Downloading 643.2MB
 800e54f99bc8 Downloading 644.8MB
 800e54f99bc8 Downloading 646.4MB
 800e54f99bc8 Downloading 647.4MB
 800e54f99bc8 Downloading 649MB
 800e54f99bc8 Downloading 650.6MB
 800e54f99bc8 Downloading 652.7MB
 800e54f99bc8 Downloading 654.9MB
 800e54f99bc8 Downloading 656.5MB
 800e54f99bc8 Downloading 658.6MB
 800e54f99bc8 Downloading 660.2MB
 800e54f99bc8 Downloading 661.8MB
 800e54f99bc8 Downloading 663.4MB
 800e54f99bc8 Downloading 665.5MB
 800e54f99bc8 Downloading 667.1MB
 800e54f99bc8 Downloading 667.7MB
 800e54f99bc8 Downloading 669.8MB
 800e54f99bc8 Downloading 670.9MB
 800e54f99bc8 Downloading 672.5MB
 800e54f99bc8 Downloading 674.6MB
 800e54f99bc8 Downloading 675.7MB
 800e54f99bc8 Downloading 677.8MB
 800e54f99bc8 Downloading 678.3MB
 800e54f99bc8 Downloading 679.9MB
 800e54f99bc8 Downloading 682.1MB
 800e54f99bc8 Downloading 683.7MB
 800e54f99bc8 Downloading 685.3MB
 800e54f99bc8 Downloading 687.4MB
 800e54f99bc8 Downloading 688.5MB
 800e54f99bc8 Downloading 689.5MB
 800e54f99bc8 Downloading 691.7MB
 800e54f99bc8 Downloading 692.7MB
 800e54f99bc8 Downloading 694.9MB
 800e54f99bc8 Downloading 696.5MB
 800e54f99bc8 Downloading 698.6MB
 800e54f99bc8 Downloading 700.2MB
 800e54f99bc8 Downloading 701.8MB
 800e54f99bc8 Downloading 703.4MB
 800e54f99bc8 Downloading 704.5MB
 800e54f99bc8 Downloading 706.1MB
 800e54f99bc8 Downloading 707.7MB
 800e54f99bc8 Downloading 709.3MB
 800e54f99bc8 Downloading 709.8MB
 800e54f99bc8 Downloading 712MB
 800e54f99bc8 Downloading 712.5MB
 800e54f99bc8 Downloading 715.2MB
 800e54f99bc8 Downloading 716.2MB
 800e54f99bc8 Downloading 717.8MB
 800e54f99bc8 Downloading 719.4MB
 800e54f99bc8 Downloading 720.5MB
 800e54f99bc8 Downloading 722.1MB
 800e54f99bc8 Downloading 723.7MB
 800e54f99bc8 Downloading 725.3MB
 800e54f99bc8 Downloading 726.9MB
 800e54f99bc8 Downloading 729MB
 800e54f99bc8 Downloading 730.6MB
 800e54f99bc8 Downloading 732.2MB
 800e54f99bc8 Downloading 733.3MB
 800e54f99bc8 Downloading 735.4MB
 800e54f99bc8 Downloading 737.1MB
 800e54f99bc8 Downloading 738.1MB
 800e54f99bc8 Downloading 739.7MB
 800e54f99bc8 Downloading 741.3MB
 800e54f99bc8 Downloading 742.4MB
 800e54f99bc8 Downloading 744MB
 800e54f99bc8 Downloading 745MB
 800e54f99bc8 Downloading 747.2MB
 800e54f99bc8 Downloading 748.2MB
 800e54f99bc8 Downloading 749.8MB
 800e54f99bc8 Downloading 751.4MB
 800e54f99bc8 Downloading 753MB
 800e54f99bc8 Downloading 754.6MB
 800e54f99bc8 Downloading 756.2MB
 800e54f99bc8 Downloading 757.3MB
 800e54f99bc8 Downloading 759.4MB
 800e54f99bc8 Downloading 761MB
 800e54f99bc8 Downloading 763.1MB
 800e54f99bc8 Downloading 764.2MB
 800e54f99bc8 Downloading 766.3MB
 800e54f99bc8 Downloading 768.5MB
 800e54f99bc8 Downloading 769.5MB
 800e54f99bc8 Downloading 771.6MB
 800e54f99bc8 Downloading 773.2MB
 800e54f99bc8 Downloading 774.3MB
 800e54f99bc8 Downloading 775.4MB
 800e54f99bc8 Downloading 776.4MB
 800e54f99bc8 Downloading 778MB
 800e54f99bc8 Downloading 779.6MB
 800e54f99bc8 Downloading 781.8MB
 800e54f99bc8 Downloading 783.9MB
 800e54f99bc8 Downloading 785MB
 800e54f99bc8 Downloading 787.1MB
 800e54f99bc8 Downloading 788.1MB
 800e54f99bc8 Downloading 789.8MB
 800e54f99bc8 Downloading 791.4MB
 800e54f99bc8 Downloading 793MB
 800e54f99bc8 Downloading 794.6MB
 800e54f99bc8 Downloading 795.6MB
 800e54f99bc8 Downloading 797.2MB
 800e54f99bc8 Downloading 799.4MB
 800e54f99bc8 Downloading 800.4MB
 800e54f99bc8 Downloading 802MB
 800e54f99bc8 Downloading 803.6MB
 800e54f99bc8 Downloading 805.2MB
 800e54f99bc8 Downloading 807.4MB
 800e54f99bc8 Downloading 809MB
 800e54f99bc8 Downloading 810MB
 800e54f99bc8 Downloading 811.6MB
 800e54f99bc8 Downloading 813.2MB
 800e54f99bc8 Downloading 814.8MB
 800e54f99bc8 Downloading 816.5MB
 800e54f99bc8 Downloading 817.5MB
 800e54f99bc8 Downloading 819.1MB
 800e54f99bc8 Downloading 820.2MB
 800e54f99bc8 Downloading 821.8MB
 800e54f99bc8 Downloading 823.4MB
 800e54f99bc8 Downloading 825MB
 800e54f99bc8 Downloading 826.6MB
 800e54f99bc8 Downloading 827.7MB
 800e54f99bc8 Downloading 829.8MB
 800e54f99bc8 Downloading 831.9MB
 800e54f99bc8 Downloading 833.5MB
 800e54f99bc8 Downloading 834.1MB
 800e54f99bc8 Downloading 836.2MB
 800e54f99bc8 Downloading 837.3MB
 800e54f99bc8 Downloading 838.4MB
 800e54f99bc8 Downloading 840MB
 800e54f99bc8 Downloading 841.5MB
 800e54f99bc8 Downloading 843.1MB
 800e54f99bc8 Downloading 844.7MB
 800e54f99bc8 Downloading 846.3MB
 800e54f99bc8 Downloading 848MB
 800e54f99bc8 Downloading 850.1MB
 800e54f99bc8 Downloading 851.7MB
 800e54f99bc8 Downloading 853.8MB
 800e54f99bc8 Downloading 854.9MB
 800e54f99bc8 Downloading 857.6MB
 800e54f99bc8 Downloading 859.2MB
 800e54f99bc8 Downloading 860.3MB
 800e54f99bc8 Downloading 861.9MB
 800e54f99bc8 Downloading 862.9MB
 800e54f99bc8 Downloading 864MB
 800e54f99bc8 Downloading 865.6MB
 800e54f99bc8 Downloading 867.2MB
 800e54f99bc8 Downloading 868.8MB
 800e54f99bc8 Downloading 870.4MB
 800e54f99bc8 Downloading 872MB
 800e54f99bc8 Downloading 873.6MB
 800e54f99bc8 Downloading 875.2MB
 800e54f99bc8 Downloading 876.3MB
 800e54f99bc8 Downloading 878.4MB
 800e54f99bc8 Downloading 880MB
 800e54f99bc8 Downloading 880.5MB
 800e54f99bc8 Downloading 882.1MB
 800e54f99bc8 Downloading 883.7MB
 800e54f99bc8 Downloading 884.2MB
 800e54f99bc8 Downloading 886.4MB
 800e54f99bc8 Downloading 887.4MB
 800e54f99bc8 Downloading 889.6MB
 800e54f99bc8 Downloading 891.7MB
 800e54f99bc8 Downloading 892.8MB
 800e54f99bc8 Downloading 893.8MB
 800e54f99bc8 Downloading 895.4MB
 800e54f99bc8 Downloading 896.5MB
 800e54f99bc8 Downloading 898.6MB
 800e54f99bc8 Downloading 901.3MB
 800e54f99bc8 Downloading 902.9MB
 800e54f99bc8 Downloading 904.5MB
 800e54f99bc8 Downloading 906.1MB
 800e54f99bc8 Downloading 907.7MB
 800e54f99bc8 Downloading 909.3MB
 800e54f99bc8 Downloading 910.9MB
 800e54f99bc8 Downloading 912.5MB
 800e54f99bc8 Downloading 913.6MB
 800e54f99bc8 Downloading 915.2MB
 800e54f99bc8 Downloading 916.8MB
 800e54f99bc8 Downloading 918.4MB
 800e54f99bc8 Downloading 920MB
 800e54f99bc8 Downloading 921.6MB
 800e54f99bc8 Downloading 922.6MB
 800e54f99bc8 Downloading 925.3MB
 800e54f99bc8 Downloading 928MB
 800e54f99bc8 Downloading 930.6MB
 800e54f99bc8 Downloading 931.7MB
 800e54f99bc8 Downloading 933.3MB
 800e54f99bc8 Downloading 934.4MB
 800e54f99bc8 Downloading 936MB
 800e54f99bc8 Downloading 937MB
 800e54f99bc8 Downloading 938.7MB
 800e54f99bc8 Downloading 940.3MB
 800e54f99bc8 Downloading 942.4MB
 800e54f99bc8 Downloading 944MB
 800e54f99bc8 Downloading 946.2MB
 800e54f99bc8 Downloading 947.8MB
 800e54f99bc8 Downloading 949.4MB
 800e54f99bc8 Downloading 951MB
 800e54f99bc8 Downloading 952MB
 800e54f99bc8 Downloading 954.1MB
 800e54f99bc8 Downloading 955.7MB
 800e54f99bc8 Downloading 956.8MB
 800e54f99bc8 Downloading 958.9MB
 800e54f99bc8 Downloading 960.6MB
 800e54f99bc8 Downloading 961.6MB
 800e54f99bc8 Downloading 963.2MB
 800e54f99bc8 Downloading 965.9MB
 800e54f99bc8 Downloading 967.5MB
 800e54f99bc8 Downloading 969.1MB
 800e54f99bc8 Downloading 969.6MB
 800e54f99bc8 Downloading 971.8MB
 800e54f99bc8 Downloading 973.4MB
 800e54f99bc8 Downloading 975MB
 800e54f99bc8 Downloading 976.6MB
 800e54f99bc8 Downloading 978.7MB
 800e54f99bc8 Downloading 980.9MB
 800e54f99bc8 Downloading 981.9MB
 800e54f99bc8 Downloading 984.1MB
 800e54f99bc8 Downloading 985.1MB
 800e54f99bc8 Downloading 986.7MB
 800e54f99bc8 Downloading 988.3MB
 800e54f99bc8 Downloading 990.5MB
 800e54f99bc8 Downloading 991MB
 800e54f99bc8 Downloading 992.6MB
 800e54f99bc8 Downloading 993.7MB
 800e54f99bc8 Downloading 995.2MB
 800e54f99bc8 Downloading 996.9MB
 800e54f99bc8 Downloading 997.9MB
 800e54f99bc8 Downloading 999.5MB
 800e54f99bc8 Downloading 1.001GB
 800e54f99bc8 Downloading 1.002GB
 800e54f99bc8 Downloading 1.004GB
 800e54f99bc8 Downloading 1.005GB
 800e54f99bc8 Downloading 1.007GB
 800e54f99bc8 Downloading 1.009GB
 800e54f99bc8 Downloading 1.011GB
 800e54f99bc8 Downloading 1.012GB
 800e54f99bc8 Downloading 1.014GB
 800e54f99bc8 Downloading 1.017GB
 800e54f99bc8 Downloading 1.018GB
 800e54f99bc8 Downloading 1.02GB
 800e54f99bc8 Downloading 1.021GB
 800e54f99bc8 Downloading 1.023GB
 800e54f99bc8 Downloading 1.025GB
 800e54f99bc8 Downloading 1.026GB
 800e54f99bc8 Downloading 1.028GB
 800e54f99bc8 Downloading 1.029GB
 800e54f99bc8 Downloading 1.031GB
 800e54f99bc8 Downloading 1.032GB
 800e54f99bc8 Downloading 1.033GB
 800e54f99bc8 Downloading 1.035GB
 800e54f99bc8 Downloading 1.037GB
 800e54f99bc8 Downloading 1.039GB
 800e54f99bc8 Downloading 1.04GB
 800e54f99bc8 Downloading 1.042GB
 800e54f99bc8 Downloading 1.043GB
 800e54f99bc8 Downloading 1.045GB
 800e54f99bc8 Downloading 1.046GB
 800e54f99bc8 Downloading 1.047GB
 800e54f99bc8 Downloading 1.049GB
 800e54f99bc8 Downloading 1.051GB
 800e54f99bc8 Downloading 1.052GB
 800e54f99bc8 Downloading 1.054GB
 800e54f99bc8 Downloading 1.055GB
 800e54f99bc8 Downloading 1.058GB
 800e54f99bc8 Downloading 1.059GB
 800e54f99bc8 Downloading 1.061GB
 800e54f99bc8 Downloading 1.063GB
 800e54f99bc8 Downloading 1.064GB
 800e54f99bc8 Downloading 1.066GB
 800e54f99bc8 Downloading 1.068GB
 800e54f99bc8 Downloading 1.068GB
 800e54f99bc8 Downloading 1.071GB
 800e54f99bc8 Downloading 1.073GB
 800e54f99bc8 Downloading 1.074GB
 800e54f99bc8 Downloading 1.075GB
 800e54f99bc8 Downloading 1.076GB
 800e54f99bc8 Downloading 1.077GB
 800e54f99bc8 Downloading 1.078GB
 800e54f99bc8 Downloading 1.08GB
 800e54f99bc8 Downloading 1.083GB
 800e54f99bc8 Downloading 1.085GB
 800e54f99bc8 Downloading 1.086GB
 800e54f99bc8 Downloading 1.088GB
 800e54f99bc8 Downloading 1.089GB
 800e54f99bc8 Downloading 1.091GB
 800e54f99bc8 Downloading 1.092GB
 800e54f99bc8 Downloading 1.093GB
 800e54f99bc8 Downloading 1.095GB
 800e54f99bc8 Downloading 1.097GB
 800e54f99bc8 Downloading 1.098GB
 800e54f99bc8 Downloading 1.1GB
 800e54f99bc8 Downloading 1.101GB
 800e54f99bc8 Downloading 1.102GB
 800e54f99bc8 Downloading 1.104GB
 800e54f99bc8 Downloading 1.106GB
 800e54f99bc8 Downloading 1.106GB
 800e54f99bc8 Downloading 1.108GB
 800e54f99bc8 Downloading 1.11GB
 800e54f99bc8 Downloading 1.11GB
 800e54f99bc8 Downloading 1.113GB
 800e54f99bc8 Downloading 1.114GB
 800e54f99bc8 Downloading 1.114GB
 800e54f99bc8 Downloading 1.117GB
 800e54f99bc8 Downloading 1.118GB
 800e54f99bc8 Downloading 1.12GB
 800e54f99bc8 Downloading 1.122GB
 800e54f99bc8 Downloading 1.123GB
 800e54f99bc8 Downloading 1.124GB
 800e54f99bc8 Downloading 1.126GB
 800e54f99bc8 Downloading 1.129GB
 800e54f99bc8 Downloading 1.13GB
 800e54f99bc8 Downloading 1.132GB
 800e54f99bc8 Downloading 1.132GB
 800e54f99bc8 Downloading 1.135GB
 800e54f99bc8 Downloading 1.136GB
 800e54f99bc8 Downloading 1.137GB
 800e54f99bc8 Downloading 1.139GB
 800e54f99bc8 Downloading 1.141GB
 800e54f99bc8 Downloading 1.144GB
 800e54f99bc8 Downloading 1.145GB
 800e54f99bc8 Downloading 1.146GB
 800e54f99bc8 Downloading 1.148GB
 800e54f99bc8 Downloading 1.149GB
 800e54f99bc8 Downloading 1.151GB
 800e54f99bc8 Downloading 1.152GB
 800e54f99bc8 Downloading 1.154GB
 800e54f99bc8 Downloading 1.158GB
 800e54f99bc8 Downloading 1.16GB
 800e54f99bc8 Downloading 1.162GB
 800e54f99bc8 Downloading 1.164GB
 800e54f99bc8 Downloading 1.165GB
 800e54f99bc8 Downloading 1.168GB
 800e54f99bc8 Downloading 1.169GB
 800e54f99bc8 Downloading 1.171GB
 800e54f99bc8 Downloading 1.172GB
 800e54f99bc8 Downloading 1.174GB
 800e54f99bc8 Downloading 1.175GB
 800e54f99bc8 Downloading 1.177GB
 800e54f99bc8 Downloading 1.178GB
 800e54f99bc8 Downloading 1.181GB
 800e54f99bc8 Downloading 1.183GB
 800e54f99bc8 Downloading 1.185GB
 800e54f99bc8 Downloading 1.186GB
 800e54f99bc8 Downloading 1.188GB
 800e54f99bc8 Downloading 1.19GB
 800e54f99bc8 Downloading 1.19GB
 800e54f99bc8 Downloading 1.191GB
 800e54f99bc8 Downloading 1.192GB
 800e54f99bc8 Downloading 1.194GB
 800e54f99bc8 Downloading 1.196GB
 800e54f99bc8 Downloading 1.198GB
 800e54f99bc8 Downloading 1.2GB
 800e54f99bc8 Downloading 1.201GB
 800e54f99bc8 Downloading 1.203GB
 800e54f99bc8 Downloading 1.204GB
 800e54f99bc8 Downloading 1.206GB
 800e54f99bc8 Downloading 1.208GB
 800e54f99bc8 Downloading 1.208GB
 800e54f99bc8 Downloading 1.211GB
 800e54f99bc8 Downloading 1.213GB
 800e54f99bc8 Downloading 1.215GB
 800e54f99bc8 Downloading 1.216GB
 800e54f99bc8 Downloading 1.217GB
 800e54f99bc8 Downloading 1.219GB
 800e54f99bc8 Downloading 1.221GB
 800e54f99bc8 Downloading 1.222GB
 800e54f99bc8 Downloading 1.224GB
 800e54f99bc8 Downloading 1.225GB
 800e54f99bc8 Downloading 1.227GB
 800e54f99bc8 Downloading 1.229GB
 800e54f99bc8 Downloading 1.231GB
 800e54f99bc8 Downloading 1.232GB
 800e54f99bc8 Downloading 1.234GB
 800e54f99bc8 Downloading 1.235GB
 800e54f99bc8 Downloading 1.237GB
 800e54f99bc8 Downloading 1.237GB
 800e54f99bc8 Downloading 1.239GB
 800e54f99bc8 Downloading 1.241GB
 800e54f99bc8 Downloading 1.241GB
 800e54f99bc8 Downloading 1.243GB
 800e54f99bc8 Downloading 1.245GB
 800e54f99bc8 Downloading 1.247GB
 800e54f99bc8 Downloading 1.249GB
 800e54f99bc8 Downloading 1.25GB
 800e54f99bc8 Downloading 1.253GB
 800e54f99bc8 Downloading 1.254GB
 800e54f99bc8 Downloading 1.255GB
 800e54f99bc8 Downloading 1.257GB
 800e54f99bc8 Downloading 1.258GB
 800e54f99bc8 Downloading 1.262GB
 800e54f99bc8 Downloading 1.263GB
 800e54f99bc8 Downloading 1.265GB
 800e54f99bc8 Downloading 1.267GB
 800e54f99bc8 Downloading 1.27GB
 800e54f99bc8 Downloading 1.271GB
 800e54f99bc8 Downloading 1.273GB
 800e54f99bc8 Downloading 1.274GB
 800e54f99bc8 Downloading 1.276GB
 800e54f99bc8 Downloading 1.278GB
 800e54f99bc8 Downloading 1.279GB
 800e54f99bc8 Downloading 1.281GB
 800e54f99bc8 Downloading 1.283GB
 800e54f99bc8 Downloading 1.285GB
 800e54f99bc8 Downloading 1.286GB
 800e54f99bc8 Downloading 1.287GB
 800e54f99bc8 Downloading 1.289GB
 800e54f99bc8 Downloading 1.29GB
 800e54f99bc8 Downloading 1.291GB
 800e54f99bc8 Downloading 1.292GB
 800e54f99bc8 Downloading 1.294GB
 800e54f99bc8 Downloading 1.297GB
 800e54f99bc8 Downloading 1.298GB
 800e54f99bc8 Downloading 1.3GB
 800e54f99bc8 Downloading 1.301GB
 800e54f99bc8 Downloading 1.304GB
 800e54f99bc8 Downloading 1.305GB
 800e54f99bc8 Downloading 1.305GB
 800e54f99bc8 Downloading 1.308GB
 800e54f99bc8 Downloading 1.309GB
 800e54f99bc8 Downloading 1.311GB
 800e54f99bc8 Downloading 1.312GB
 800e54f99bc8 Downloading 1.314GB
 800e54f99bc8 Downloading 1.316GB
 800e54f99bc8 Downloading 1.317GB
 800e54f99bc8 Downloading 1.319GB
 800e54f99bc8 Downloading 1.32GB
 800e54f99bc8 Downloading 1.322GB
 800e54f99bc8 Downloading 1.324GB
 800e54f99bc8 Downloading 1.325GB
 800e54f99bc8 Downloading 1.326GB
 800e54f99bc8 Downloading 1.329GB
 800e54f99bc8 Downloading 1.331GB
 800e54f99bc8 Downloading 1.334GB
 800e54f99bc8 Downloading 1.335GB
 800e54f99bc8 Downloading 1.336GB
 800e54f99bc8 Downloading 1.337GB
 800e54f99bc8 Downloading 1.34GB
 800e54f99bc8 Downloading 1.342GB
 800e54f99bc8 Downloading 1.342GB
 800e54f99bc8 Downloading 1.344GB
 800e54f99bc8 Downloading 1.345GB
 800e54f99bc8 Downloading 1.347GB
 800e54f99bc8 Downloading 1.348GB
 800e54f99bc8 Downloading 1.349GB
 800e54f99bc8 Downloading 1.351GB
 800e54f99bc8 Downloading 1.352GB
 800e54f99bc8 Downloading 1.353GB
 800e54f99bc8 Downloading 1.354GB
 800e54f99bc8 Downloading 1.357GB
 800e54f99bc8 Downloading 1.357GB
 800e54f99bc8 Downloading 1.358GB
 800e54f99bc8 Downloading 1.36GB
 800e54f99bc8 Downloading 1.361GB
 800e54f99bc8 Downloading 1.364GB
 800e54f99bc8 Downloading 1.365GB
 800e54f99bc8 Downloading 1.367GB
 800e54f99bc8 Downloading 1.368GB
 800e54f99bc8 Downloading 1.369GB
 800e54f99bc8 Downloading 1.371GB
 800e54f99bc8 Downloading 1.373GB
 800e54f99bc8 Downloading 1.375GB
 800e54f99bc8 Downloading 1.376GB
 800e54f99bc8 Downloading 1.377GB
 800e54f99bc8 Downloading 1.378GB
 800e54f99bc8 Downloading 1.38GB
 800e54f99bc8 Downloading 1.382GB
 800e54f99bc8 Downloading 1.382GB
 800e54f99bc8 Downloading 1.383GB
 800e54f99bc8 Downloading 1.385GB
 800e54f99bc8 Downloading 1.387GB
 800e54f99bc8 Downloading 1.39GB
 800e54f99bc8 Downloading 1.39GB
 800e54f99bc8 Downloading 1.392GB
 800e54f99bc8 Downloading 1.394GB
 800e54f99bc8 Downloading 1.396GB
 800e54f99bc8 Downloading 1.397GB
 800e54f99bc8 Downloading 1.399GB
 800e54f99bc8 Downloading 1.401GB
 800e54f99bc8 Downloading 1.402GB
 800e54f99bc8 Downloading 1.404GB
 800e54f99bc8 Downloading 1.406GB
 800e54f99bc8 Downloading 1.408GB
 800e54f99bc8 Downloading 1.41GB
 800e54f99bc8 Downloading 1.411GB
 800e54f99bc8 Downloading 1.414GB
 800e54f99bc8 Downloading 1.415GB
 800e54f99bc8 Downloading 1.417GB
 800e54f99bc8 Downloading 1.418GB
 800e54f99bc8 Downloading 1.42GB
 800e54f99bc8 Downloading 1.421GB
 800e54f99bc8 Downloading 1.423GB
 800e54f99bc8 Downloading 1.424GB
 800e54f99bc8 Downloading 1.426GB
 800e54f99bc8 Downloading 1.427GB
 800e54f99bc8 Downloading 1.428GB
 800e54f99bc8 Downloading 1.43GB
 800e54f99bc8 Downloading 1.431GB
 800e54f99bc8 Downloading 1.433GB
 800e54f99bc8 Downloading 1.435GB
 800e54f99bc8 Downloading 1.437GB
 800e54f99bc8 Downloading 1.438GB
 800e54f99bc8 Downloading 1.439GB
 800e54f99bc8 Downloading 1.442GB
 800e54f99bc8 Downloading 1.444GB
 800e54f99bc8 Downloading 1.445GB
 800e54f99bc8 Downloading 1.446GB
 800e54f99bc8 Downloading 1.448GB
 800e54f99bc8 Downloading 1.451GB
 800e54f99bc8 Downloading 1.453GB
 800e54f99bc8 Downloading 1.455GB
 800e54f99bc8 Downloading 1.456GB
 800e54f99bc8 Downloading 1.457GB
 800e54f99bc8 Downloading 1.46GB
 800e54f99bc8 Downloading 1.461GB
 800e54f99bc8 Downloading 1.463GB
 800e54f99bc8 Downloading 1.463GB
 800e54f99bc8 Downloading 1.466GB
 800e54f99bc8 Downloading 1.467GB
 800e54f99bc8 Downloading 1.468GB
 800e54f99bc8 Downloading 1.469GB
 800e54f99bc8 Downloading 1.471GB
 800e54f99bc8 Downloading 1.473GB
 800e54f99bc8 Downloading 1.474GB
 800e54f99bc8 Downloading 1.475GB
 800e54f99bc8 Downloading 1.477GB
 800e54f99bc8 Downloading 1.478GB
 800e54f99bc8 Downloading 1.48GB
 800e54f99bc8 Downloading 1.481GB
 800e54f99bc8 Downloading 1.483GB
 800e54f99bc8 Downloading 1.485GB
 800e54f99bc8 Downloading 1.485GB
 800e54f99bc8 Downloading 1.486GB
 800e54f99bc8 Downloading 1.489GB
 800e54f99bc8 Downloading 1.49GB
 800e54f99bc8 Downloading 1.492GB
 800e54f99bc8 Downloading 1.493GB
 800e54f99bc8 Downloading 1.494GB
 800e54f99bc8 Downloading 1.496GB
 800e54f99bc8 Downloading 1.497GB
 800e54f99bc8 Downloading 1.498GB
 800e54f99bc8 Downloading 1.501GB
 800e54f99bc8 Downloading 1.502GB
 800e54f99bc8 Downloading 1.503GB
 800e54f99bc8 Downloading 1.505GB
 800e54f99bc8 Downloading 1.507GB
 800e54f99bc8 Downloading 1.509GB
 800e54f99bc8 Downloading 1.51GB
 800e54f99bc8 Downloading 1.512GB
 800e54f99bc8 Downloading 1.513GB
 800e54f99bc8 Downloading 1.515GB
 800e54f99bc8 Downloading 1.516GB
 800e54f99bc8 Downloading 1.518GB
 800e54f99bc8 Downloading 1.519GB
 800e54f99bc8 Downloading 1.521GB
 800e54f99bc8 Downloading 1.523GB
 800e54f99bc8 Downloading 1.525GB
 800e54f99bc8 Downloading 1.526GB
 800e54f99bc8 Downloading 1.529GB
 800e54f99bc8 Downloading 1.531GB
 800e54f99bc8 Downloading 1.534GB
 800e54f99bc8 Downloading 1.534GB
 800e54f99bc8 Downloading 1.536GB
 800e54f99bc8 Downloading 1.538GB
 800e54f99bc8 Downloading 1.54GB
 800e54f99bc8 Downloading 1.541GB
 800e54f99bc8 Downloading 1.543GB
 800e54f99bc8 Downloading 1.544GB
 800e54f99bc8 Downloading 1.546GB
 800e54f99bc8 Downloading 1.548GB
 800e54f99bc8 Downloading 1.549GB
 800e54f99bc8 Downloading 1.551GB
 800e54f99bc8 Downloading 1.553GB
 800e54f99bc8 Downloading 1.555GB
 800e54f99bc8 Downloading 1.556GB
 800e54f99bc8 Downloading 1.557GB
 800e54f99bc8 Downloading 1.559GB
 800e54f99bc8 Downloading 1.56GB
 800e54f99bc8 Downloading 1.563GB
 800e54f99bc8 Downloading 1.564GB
 800e54f99bc8 Downloading 1.565GB
 800e54f99bc8 Downloading 1.567GB
 800e54f99bc8 Downloading 1.567GB
 800e54f99bc8 Downloading 1.569GB
 800e54f99bc8 Downloading 1.573GB
 800e54f99bc8 Downloading 1.574GB
 800e54f99bc8 Downloading 1.577GB
 800e54f99bc8 Downloading 1.578GB
 800e54f99bc8 Downloading 1.579GB
 800e54f99bc8 Downloading 1.581GB
 800e54f99bc8 Downloading 1.583GB
 800e54f99bc8 Downloading 1.584GB
 800e54f99bc8 Downloading 1.586GB
 800e54f99bc8 Downloading 1.587GB
 800e54f99bc8 Downloading 1.589GB
 800e54f99bc8 Downloading 1.59GB
 800e54f99bc8 Downloading 1.592GB
 800e54f99bc8 Downloading 1.594GB
 800e54f99bc8 Downloading 1.595GB
 800e54f99bc8 Downloading 1.597GB
 800e54f99bc8 Downloading 1.599GB
 800e54f99bc8 Downloading 1.6GB
 800e54f99bc8 Downloading 1.602GB
 800e54f99bc8 Downloading 1.604GB
 800e54f99bc8 Downloading 1.605GB
 800e54f99bc8 Downloading 1.607GB
 800e54f99bc8 Downloading 1.608GB
 800e54f99bc8 Downloading 1.609GB
 800e54f99bc8 Downloading 1.612GB
 800e54f99bc8 Downloading 1.614GB
 800e54f99bc8 Downloading 1.615GB
 800e54f99bc8 Downloading 1.616GB
 800e54f99bc8 Downloading 1.618GB
 800e54f99bc8 Downloading 1.619GB
 800e54f99bc8 Downloading 1.621GB
 800e54f99bc8 Downloading 1.623GB
 800e54f99bc8 Downloading 1.625GB
 800e54f99bc8 Downloading 1.626GB
 800e54f99bc8 Downloading 1.63GB
 800e54f99bc8 Verifying Checksum 0B
 800e54f99bc8 Download complete 0B
 800e54f99bc8 Extracting 557.1kB
 800e54f99bc8 Extracting 11.14MB
 800e54f99bc8 Extracting 21.17MB
 800e54f99bc8 Extracting 33.98MB
 800e54f99bc8 Extracting 48.46MB
 800e54f99bc8 Extracting 66.85MB
 800e54f99bc8 Extracting 85.79MB
 800e54f99bc8 Extracting 103.6MB
 800e54f99bc8 Extracting 116.4MB
 800e54f99bc8 Extracting 128.1MB
 800e54f99bc8 Extracting 138.1MB
 800e54f99bc8 Extracting 144.8MB
 800e54f99bc8 Extracting 158.2MB
 800e54f99bc8 Extracting 171MB
 800e54f99bc8 Extracting 183.3MB
 800e54f99bc8 Extracting 197.2MB
 800e54f99bc8 Extracting 209.5MB
 800e54f99bc8 Extracting 218.9MB
 800e54f99bc8 Extracting 229MB
 800e54f99bc8 Extracting 238.4MB
 800e54f99bc8 Extracting 249MB
 800e54f99bc8 Extracting 260.7MB
 800e54f99bc8 Extracting 271.8MB
 800e54f99bc8 Extracting 280.8MB
 800e54f99bc8 Extracting 289.1MB
 800e54f99bc8 Extracting 299.1MB
 800e54f99bc8 Extracting 309.7MB
 800e54f99bc8 Extracting 318.1MB
 800e54f99bc8 Extracting 325.9MB
 800e54f99bc8 Extracting 332.6MB
 800e54f99bc8 Extracting 340.4MB
 800e54f99bc8 Extracting 347MB
 800e54f99bc8 Extracting 356MB
 800e54f99bc8 Extracting 366.5MB
 800e54f99bc8 Extracting 376.6MB
 800e54f99bc8 Extracting 388.3MB
 800e54f99bc8 Extracting 400MB
 800e54f99bc8 Extracting 411.7MB
 800e54f99bc8 Extracting 422.8MB
 800e54f99bc8 Extracting 431.7MB
 800e54f99bc8 Extracting 442.9MB
 800e54f99bc8 Extracting 454MB
 800e54f99bc8 Extracting 459.6MB
 800e54f99bc8 Extracting 466.8MB
 800e54f99bc8 Extracting 475.2MB
 800e54f99bc8 Extracting 483MB
 800e54f99bc8 Extracting 491.3MB
 800e54f99bc8 Extracting 499.1MB
 800e54f99bc8 Extracting 505.2MB
 800e54f99bc8 Extracting 511.9MB
 800e54f99bc8 Extracting 520.3MB
 800e54f99bc8 Extracting 529.2MB
 800e54f99bc8 Extracting 537MB
 800e54f99bc8 Extracting 544.8MB
 800e54f99bc8 Extracting 549.8MB
 800e54f99bc8 Extracting 555.9MB
 800e54f99bc8 Extracting 562.6MB
 800e54f99bc8 Extracting 568.8MB
 800e54f99bc8 Extracting 575.4MB
 800e54f99bc8 Extracting 582.1MB
 800e54f99bc8 Extracting 588.8MB
 800e54f99bc8 Extracting 596MB
 800e54f99bc8 Extracting 604.4MB
 800e54f99bc8 Extracting 611.6MB
 800e54f99bc8 Extracting 617.8MB
 800e54f99bc8 Extracting 623.3MB
 800e54f99bc8 Extracting 631.1MB
 800e54f99bc8 Extracting 635MB
 800e54f99bc8 Extracting 638.4MB
 800e54f99bc8 Extracting 640.1MB
 800e54f99bc8 Extracting 642.8MB
 800e54f99bc8 Extracting 646.2MB
 800e54f99bc8 Extracting 649.5MB
 800e54f99bc8 Extracting 652.9MB
 800e54f99bc8 Extracting 659MB
 800e54f99bc8 Extracting 663.5MB
 800e54f99bc8 Extracting 669MB
 800e54f99bc8 Extracting 673.5MB
 800e54f99bc8 Extracting 677.4MB
 800e54f99bc8 Extracting 679.6MB
 800e54f99bc8 Extracting 681.8MB
 800e54f99bc8 Extracting 685.7MB
 800e54f99bc8 Extracting 688.5MB
 800e54f99bc8 Extracting 690.2MB
 800e54f99bc8 Extracting 696.9MB
 800e54f99bc8 Extracting 705.8MB
 800e54f99bc8 Extracting 710.8MB
 800e54f99bc8 Extracting 720.8MB
 800e54f99bc8 Extracting 727.5MB
 800e54f99bc8 Extracting 734.8MB
 800e54f99bc8 Extracting 742MB
 800e54f99bc8 Extracting 749.8MB
 800e54f99bc8 Extracting 758.2MB
 800e54f99bc8 Extracting 764.3MB
 800e54f99bc8 Extracting 769.3MB
 800e54f99bc8 Extracting 772.6MB
 800e54f99bc8 Extracting 775.4MB
 800e54f99bc8 Extracting 776MB
 800e54f99bc8 Extracting 776.5MB
 800e54f99bc8 Extracting 777.7MB
 800e54f99bc8 Extracting 779.9MB
 800e54f99bc8 Extracting 786MB
 800e54f99bc8 Extracting 794.4MB
 800e54f99bc8 Extracting 801.6MB
 800e54f99bc8 Extracting 805.5MB
 800e54f99bc8 Extracting 813.9MB
 800e54f99bc8 Extracting 820MB
 800e54f99bc8 Extracting 821.7MB
 800e54f99bc8 Extracting 825MB
 800e54f99bc8 Extracting 827.8MB
 800e54f99bc8 Extracting 831.1MB
 800e54f99bc8 Extracting 836.7MB
 800e54f99bc8 Extracting 845.6MB
 800e54f99bc8 Extracting 855.6MB
 800e54f99bc8 Extracting 864MB
 800e54f99bc8 Extracting 872.9MB
 800e54f99bc8 Extracting 879MB
 800e54f99bc8 Extracting 881.3MB
 800e54f99bc8 Extracting 887.9MB
 800e54f99bc8 Extracting 894.6MB
 800e54f99bc8 Extracting 901.9MB
 800e54f99bc8 Extracting 903MB
 800e54f99bc8 Extracting 905.2MB
 800e54f99bc8 Extracting 907.4MB
 800e54f99bc8 Extracting 910.2MB
 800e54f99bc8 Extracting 911.3MB
 800e54f99bc8 Extracting 914.1MB
 800e54f99bc8 Extracting 919.7MB
 800e54f99bc8 Extracting 924.7MB
 800e54f99bc8 Extracting 929.7MB
 800e54f99bc8 Extracting 935.3MB
 800e54f99bc8 Extracting 940.9MB
 800e54f99bc8 Extracting 949.8MB
 800e54f99bc8 Extracting 954.2MB
 800e54f99bc8 Extracting 957MB
 800e54f99bc8 Extracting 959.8MB
 800e54f99bc8 Extracting 962.6MB
 800e54f99bc8 Extracting 965.9MB
 800e54f99bc8 Extracting 974.3MB
 800e54f99bc8 Extracting 983.8MB
 800e54f99bc8 Extracting 991.6MB
 800e54f99bc8 Extracting 998.8MB
 800e54f99bc8 Extracting 1.007GB
 800e54f99bc8 Extracting 1.011GB
 800e54f99bc8 Extracting 1.012GB
 800e54f99bc8 Extracting 1.014GB
 800e54f99bc8 Extracting 1.024GB
 800e54f99bc8 Extracting 1.033GB
 800e54f99bc8 Extracting 1.036GB
 800e54f99bc8 Extracting 1.039GB
 800e54f99bc8 Extracting 1.043GB
 800e54f99bc8 Extracting 1.045GB
 800e54f99bc8 Extracting 1.046GB
 800e54f99bc8 Extracting 1.049GB
 800e54f99bc8 Extracting 1.051GB
 800e54f99bc8 Extracting 1.052GB
 800e54f99bc8 Extracting 1.052GB
 800e54f99bc8 Extracting 1.055GB
 800e54f99bc8 Extracting 1.057GB
 800e54f99bc8 Extracting 1.059GB
 800e54f99bc8 Extracting 1.06GB
 800e54f99bc8 Extracting 1.061GB
 800e54f99bc8 Extracting 1.061GB
 800e54f99bc8 Extracting 1.062GB
 800e54f99bc8 Extracting 1.063GB
 800e54f99bc8 Extracting 1.064GB
 800e54f99bc8 Extracting 1.065GB
 800e54f99bc8 Extracting 1.065GB
 800e54f99bc8 Extracting 1.066GB
 800e54f99bc8 Extracting 1.068GB
 800e54f99bc8 Extracting 1.07GB
 800e54f99bc8 Extracting 1.071GB
 800e54f99bc8 Extracting 1.072GB
 800e54f99bc8 Extracting 1.072GB
 800e54f99bc8 Extracting 1.073GB
 800e54f99bc8 Extracting 1.073GB
 800e54f99bc8 Extracting 1.075GB
 800e54f99bc8 Extracting 1.076GB
 800e54f99bc8 Extracting 1.076GB
 800e54f99bc8 Extracting 1.077GB
 800e54f99bc8 Extracting 1.077GB
 800e54f99bc8 Extracting 1.078GB
 800e54f99bc8 Extracting 1.078GB
 800e54f99bc8 Extracting 1.081GB
 800e54f99bc8 Extracting 1.082GB
 800e54f99bc8 Extracting 1.082GB
 800e54f99bc8 Extracting 1.083GB
 800e54f99bc8 Extracting 1.084GB
 800e54f99bc8 Extracting 1.086GB
 800e54f99bc8 Extracting 1.088GB
 800e54f99bc8 Extracting 1.09GB
 800e54f99bc8 Extracting 1.092GB
 800e54f99bc8 Extracting 1.095GB
 800e54f99bc8 Extracting 1.096GB
 800e54f99bc8 Extracting 1.096GB
 800e54f99bc8 Extracting 1.099GB
 800e54f99bc8 Extracting 1.106GB
 800e54f99bc8 Extracting 1.111GB
 800e54f99bc8 Extracting 1.116GB
 800e54f99bc8 Extracting 1.122GB
 800e54f99bc8 Extracting 1.128GB
 800e54f99bc8 Extracting 1.138GB
 800e54f99bc8 Extracting 1.146GB
 800e54f99bc8 Extracting 1.151GB
 800e54f99bc8 Extracting 1.159GB
 800e54f99bc8 Extracting 1.166GB
 800e54f99bc8 Extracting 1.174GB
 800e54f99bc8 Extracting 1.18GB
 800e54f99bc8 Extracting 1.187GB
 800e54f99bc8 Extracting 1.195GB
 800e54f99bc8 Extracting 1.204GB
 800e54f99bc8 Extracting 1.209GB
 800e54f99bc8 Extracting 1.217GB
 800e54f99bc8 Extracting 1.226GB
 800e54f99bc8 Extracting 1.234GB
 800e54f99bc8 Extracting 1.24GB
 800e54f99bc8 Extracting 1.25GB
 800e54f99bc8 Extracting 1.257GB
 800e54f99bc8 Extracting 1.264GB
 800e54f99bc8 Extracting 1.272GB
 800e54f99bc8 Extracting 1.282GB
 800e54f99bc8 Extracting 1.287GB
 800e54f99bc8 Extracting 1.292GB
 800e54f99bc8 Extracting 1.301GB
 800e54f99bc8 Extracting 1.307GB
 800e54f99bc8 Extracting 1.312GB
 800e54f99bc8 Extracting 1.32GB
 800e54f99bc8 Extracting 1.329GB
 800e54f99bc8 Extracting 1.335GB
 800e54f99bc8 Extracting 1.343GB
 800e54f99bc8 Extracting 1.35GB
 800e54f99bc8 Extracting 1.358GB
 800e54f99bc8 Extracting 1.367GB
 800e54f99bc8 Extracting 1.374GB
 800e54f99bc8 Extracting 1.381GB
 800e54f99bc8 Extracting 1.389GB
 800e54f99bc8 Extracting 1.395GB
 800e54f99bc8 Extracting 1.398GB
 800e54f99bc8 Extracting 1.402GB
 800e54f99bc8 Extracting 1.405GB
 800e54f99bc8 Extracting 1.408GB
 800e54f99bc8 Extracting 1.41GB
 800e54f99bc8 Extracting 1.412GB
 800e54f99bc8 Extracting 1.415GB
 800e54f99bc8 Extracting 1.418GB
 800e54f99bc8 Extracting 1.421GB
 800e54f99bc8 Extracting 1.422GB
 800e54f99bc8 Extracting 1.426GB
 800e54f99bc8 Extracting 1.429GB
 800e54f99bc8 Extracting 1.432GB
 800e54f99bc8 Extracting 1.436GB
 800e54f99bc8 Extracting 1.439GB
 800e54f99bc8 Extracting 1.443GB
 800e54f99bc8 Extracting 1.447GB
 800e54f99bc8 Extracting 1.449GB
 800e54f99bc8 Extracting 1.452GB
 800e54f99bc8 Extracting 1.454GB
 800e54f99bc8 Extracting 1.457GB
 800e54f99bc8 Extracting 1.46GB
 800e54f99bc8 Extracting 1.463GB
 800e54f99bc8 Extracting 1.467GB
 800e54f99bc8 Extracting 1.47GB
 800e54f99bc8 Extracting 1.474GB
 800e54f99bc8 Extracting 1.478GB
 800e54f99bc8 Extracting 1.481GB
 800e54f99bc8 Extracting 1.483GB
 800e54f99bc8 Extracting 1.485GB
 800e54f99bc8 Extracting 1.492GB
 800e54f99bc8 Extracting 1.498GB
 800e54f99bc8 Extracting 1.505GB
 800e54f99bc8 Extracting 1.512GB
 800e54f99bc8 Extracting 1.52GB
 800e54f99bc8 Extracting 1.526GB
 800e54f99bc8 Extracting 1.534GB
 800e54f99bc8 Extracting 1.542GB
 800e54f99bc8 Extracting 1.552GB
 800e54f99bc8 Extracting 1.562GB
 800e54f99bc8 Extracting 1.569GB
 800e54f99bc8 Extracting 1.576GB
 800e54f99bc8 Extracting 1.581GB
 800e54f99bc8 Extracting 1.59GB
 800e54f99bc8 Extracting 1.599GB
 800e54f99bc8 Extracting 1.607GB
 800e54f99bc8 Extracting 1.614GB
 800e54f99bc8 Extracting 1.622GB
 800e54f99bc8 Extracting 1.629GB
 800e54f99bc8 Extracting 1.632GB
 800e54f99bc8 Pull complete 0B
 ca2388ea23e9 Extracting 13.02kB
 ca2388ea23e9 Extracting 13.02kB
 ca2388ea23e9 Pull complete 0B
 72a7b0c3cfe1 Extracting 32.77kB
 72a7b0c3cfe1 Extracting 113.1kB
 72a7b0c3cfe1 Extracting 113.1kB
 72a7b0c3cfe1 Pull complete 0B
 Image releases-docker.jfrog.io/jfrog/artifactory-oss:latest Pulled 
 Network artifactory_default Creating 
 Volume artifactory_artifactory_data Creating 
 Volume artifactory_postgres_data Creating 
 Volume artifactory_postgres_data Created 
 Volume artifactory_artifactory_data Created 
 Network artifactory_default Created 
 Container artifactory-postgres Creating 
 Container artifactory-postgres Created 
 Container artifactory Creating 
 Container artifactory Created 
 Container artifactory-postgres Starting 
 Container artifactory-postgres Started 
 Container artifactory-postgres Waiting 
 Container artifactory-postgres Healthy 
 Container artifactory Starting 
 Container artifactory Started 

### Шаг 4. Проверка контейнеров
$ docker compose ps
NAME                   IMAGE                                                   COMMAND                  SERVICE       CREATED         STATUS                                     PORTS
artifactory            releases-docker.jfrog.io/jfrog/artifactory-oss:latest   "/usr/local/bin/fips…"   artifactory   6 seconds ago   Up Less than a second (health: starting)   0.0.0.0:8081-8082->8081-8082/tcp, [::]:8081-8082->8081-8082/tcp
artifactory-postgres   postgres:16-alpine                                      "docker-entrypoint.s…"   postgres      6 seconds ago   Up 6 seconds (healthy)                     5432/tcp

Ожидаемый результат: две строки (artifactory, artifactory-postgres) со статусом Up.
Если artifactory только что создан — сервис внутри поднимается 3-7 минут (задание 2).
```

Скриншот: `screenshots/1_CleanUP.PNG`

![1_CleanUP.PNG](screenshots/1_CleanUP.PNG)

Скриншот: `screenshots/Container_UP.PNG`

![Container_UP.PNG](screenshots/Container_UP.PNG)

## Задание 02. Первый запуск платформы (warming up)

Лог: `report/02-health.log`

```
=== report/02-health.log ===
=== Задание 2. Ожидание готовности ===
Дата: 2026-12-21 04:43:38
Хост: http://localhost:8081

Проверяем http://localhost:8082/router/api/v1/system/health каждые 30 секунд (первые запуски занимают 3-7 минут).

Попытка 1: код 000000 — сервис ещё не готов, жду 30 секунд... (docker compose logs -f — чтобы смотреть внутрь)
Попытка 2: код 000000 — сервис ещё не готов, жду 30 секунд... (docker compose logs -f — чтобы смотреть внутрь)
Попытка 3: код 503 — сервис ещё не готов, жду 30 секунд... (docker compose logs -f — чтобы смотреть внутрь)
Попытка 4: код 503 — сервис ещё не готов, жду 30 секунд... (docker compose logs -f — чтобы смотреть внутрь)
Попытка 5: код 200 — сервис готов.

### Итог health-проверки
$ curl http://localhost:8082/router/api/v1/system/health
HTTP-код: 200
{
	"router": {
		"node_id": "c37f3c16486c",
		"state": "HEALTHY",
		"message": "OK",
		"required_service_types": [
			"jfrt",
			"jfac",
			"jfmd",
			"jffe",
			"jfob",
			"jfcfg",
			"jfevt",
			"jftpl",
			"jfbus"
		]
	},
	"services": [
		{
			"service_id": "jfac@01mabzsnpkqj1c13z01hkt01ec",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfbus@01mabzredsdpsb1sh1netm0djt",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfcfg@01mabzsnpkqj1c13z01hkt01ec",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfevt@01mabzsnpkqj1c13z01hkt01ec",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jffe@01mabzsnpkqj1c13z01hkt01ec",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfmd@01mabzsbtzv57afdra81rwmsd5",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfob@01mabzredsdpsb1sh1netm0djt",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jfrt@01mabztan6f5rd1ffrwsw60mk1",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		},
		{
			"service_id": "jftpl@0000",
			"node_id": "c37f3c16486c",
			"state": "HEALTHY",
			"message": "OK"
		}
	]
}

### Проверка UI
$ curl -o /dev/null -w '%{http_code}' http://localhost:8082/ui/
HTTP-код: 200

РЕЗУЛЬТАТ: health=200, UI=200 — стенд готов.
```

Скриншот: `screenshots/Start_JFrog.PNG`

![Start_JFrog.PNG](screenshots/Start_JFrog.PNG)

## Задание 03. Онбординг и смена пароля администратора

Лог: `report/03-login.log`

```
=== report/03-login.log ===
=== Задание 3. Вход в интерфейс и смена пароля ===
Дата: 2026-12-21 05:19:08
Хост: http://localhost:8081

Эти шаги выполняются руками в браузере (автоматизировать мастер нельзя):

  1. Откройте http://localhost:8082
  2. Username: admin   Password: password
  3. Мастер первичной настройки: задайте НОВЫЙ пароль и обязательно запишите его.
     Остальные шаги мастера — Skip.
  4. Убедитесь, что открылся главный экран (слева меню, сверху Application/Administration).

Сделайте скриншот главного экрана — он пойдёт в отчёт (report/03-login.png).

### Автопроверка: пароль подходит к API?
$ curl -u admin:*** http://localhost:8081/artifactory/api/system/ping
HTTP-код: 503

ПРОБЛЕМА: API не принял пароль (код 503).
Смените пароль в интерфейсе (шаги выше) и запустите:
  export ART_PASSWORD='ваш новый пароль'
  bash task03-login.sh
```

Скриншот: `screenshots/Start_JFrog2.PNG`

![Start_JFrog2.PNG](screenshots/Start_JFrog2.PNG)

Скриншот: `screenshots/Start_JFrog3.PNG`

![Start_JFrog3.PNG](screenshots/Start_JFrog3.PNG)

Скриншот: `screenshots/Start_JFrog4.PNG`

![Start_JFrog4.PNG](screenshots/Start_JFrog4.PNG)

## Задание 04. Создание локального репозитория myapp-local (UI)

Лог: `report/04-repo-ui.log`

```
=== report/04-repo-ui.log ===
=== Задание 4. Создание репозитория в интерфейсе ===
Дата: 2026-12-21 06:39:46
Хост: http://localhost:8081

Репозиторий создаётся мышкой в интерфейсе (в бесплатной версии API на это запрещён):

  1. http://localhost:8082 -> шестерёнка (Administration) -> Repositories
  2. Add Repositories -> Local Repository
  3. Тип пакетов: Generic
  4. Repository Key: myapp-local
  5. Save & Finish

Сделайте скриншот списка репозиториев — в отчёт (report/04-repo-ui.png).

### Автопроверка: репозиторий появился?
$ curl -u admin:*** http://localhost:8081/artifactory/api/repositories
[ {
  "key" : "example-repo-local",
  "description" : "Example artifactory repository",
  "type" : "LOCAL",
  "url" : "http://localhost:8081/artifactory/example-repo-local",
  "packageType" : "Generic"
}, {
  "key" : "myapp-local",
  "description" : "",
  "type" : "LOCAL",
  "url" : "http://localhost:8081/artifactory/myapp-local",
  "packageType" : "Generic"
} ]

РЕЗУЛЬТАТ: myapp-local найден в списке репозиториев.
```

Скриншот: `screenshots/Start_JFrog5.PNG`

![Start_JFrog5.PNG](screenshots/Start_JFrog5.PNG)

Скриншот: `screenshots/Start_JFrog6.PNG`

![Start_JFrog6.PNG](screenshots/Start_JFrog6.PNG)

Скриншот: `screenshots/Start_JFrog7_repo_list.PNG`

![Start_JFrog7_repo_list.PNG](screenshots/Start_JFrog7_repo_list.PNG)

## Задание 05. Проверка репозитория через API

Лог: `report/05-repo-api.log`

```
=== report/05-repo-api.log ===
=== Задание 5. Список репозиториев через API ===
Дата: 2026-12-21 06:42:32
Хост: http://localhost:8081

### Шаг 1. Запрос
$ curl -u admin:*** http://localhost:8081/artifactory/api/repositories
[ {
  "key" : "example-repo-local",
  "description" : "Example artifactory repository",
  "type" : "LOCAL",
  "url" : "http://localhost:8081/artifactory/example-repo-local",
  "packageType" : "Generic"
}, {
  "key" : "myapp-local",
  "description" : "",
  "type" : "LOCAL",
  "url" : "http://localhost:8081/artifactory/myapp-local",
  "packageType" : "Generic"
} ]

### Шаг 2. Разбор ответа
В списке есть блок с "key" : "myapp-local" — репозиторий создан.

### Шаг 3 (справка). Создание репозитория через API
Команда вида:
  curl -u admin:*** -X PUT -H 'Content-Type: application/json' \
       -d '{"rclass":"local","packageType":"generic"}' \
       http://localhost:8081/artifactory/api/repositories/test-api-local
Ответ в бесплатной версии: 'This REST API is available only in Artifactory Pro' — это НЕ ошибка.
```

Скриншот: `screenshots/task05_.PNG`

![task05_.PNG](screenshots/task05_.PNG)

## Задание 06. Сборка приложения и упаковка в tar.gz

Лог: `report/06-build-app.log`

```
=== report/06-build-app.log ===
=== Задание 6. Собираем приложение и архив ===
Дата: 2026-12-21 06:44:23
Хост: http://localhost:8081

### Шаг 2. Создаём приложение
Созданы файлы:
total 16
drwxrwxr-x 2 root root 4096 Dec 21 06:44 .
drwxr-xr-x 3 root root 4096 Dec 21 06:44 ..
-rw-rw-r-- 1 root root   26 Dec 21 06:44 main.py
-rw-rw-r-- 1 root root    6 Dec 21 06:44 VERSION

### Шаг 3. Упаковка
$ tar -czf myapp-1.0.0.tar.gz -C myapp .

### Шаг 4. Проверка архива
$ ls -la myapp-1.0.0.tar.gz
-rw-rw-r-- 1 root root 206 Dec 21 06:44 task06-build-app/myapp-1.0.0.tar.gz

$ tar -tzf myapp-1.0.0.tar.gz
./
./main.py
./VERSION

РЕЗУЛЬТАТ: архив создан, внутри ./main.py и ./VERSION.
```

## Задание 07. Публикация артефакта (HTTP 201)

Лог: `report/07-upload.log`

```
=== report/07-upload.log ===
=== Задание 7. Публикация артефакта ===
Дата: 2026-12-21 06:45:34
Хост: http://localhost:8081

### Шаг 1. Копируем архив из задания 6
total 20
drwxr-xr-x  2 root root 4096 Dec 21 06:45 .
drwxrwxr-x 28 root root 4096 Dec 21 04:37 ..
-rw-rw-r--  1 root root  206 Dec 21 06:45 myapp-1.0.0.tar.gz
-rw-r--r--  1 root root 1805 Dec  3 19:41 README.md
-rw-r--r--  1 root root  340 Dec  3 19:41 upload.sh

### Шаг 2-3. Загрузка в myapp-local/myapp/1.0.0/
$ curl -u admin:*** -T myapp-1.0.0.tar.gz http://localhost:8081/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz
{
  "repo" : "myapp-local",
  "path" : "/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "created" : "2026-12-21T11:45:35.408Z",
  "createdBy" : "admin",
  "downloadUri" : "http://localhost:8081/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "mimeType" : "application/x-gzip",
  "size" : "206",
  "checksums" : {
    "sha1" : "17afb58d76c55358d6265a60ede503250b712344",
    "md5" : "742ee731d19d1742795ebbc4a097c2a5",
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"
  },
  "originalChecksums" : {
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"
  },
  "uri" : "http://localhost:8081/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
}
HTTP_CODE:201


РЕЗУЛЬТАТ: артефакт опубликован (код 201). Artifactory посчитал контрольные суммы при загрузке (см. JSON выше).
```

Скриншот: `screenshots/TASK07.PNG`

![TASK07.PNG](screenshots/TASK07.PNG)

## Задание 08. Артефакт в интерфейсе и контрольные суммы

Лог: `report/08-ui-artifact.log`

```
=== report/08-ui-artifact.log ===
=== Задание 8. Артефакт в интерфейсе ===
Дата: 2026-12-21 06:49:08
Хост: http://localhost:8081

Ручные шаги в браузере (http://localhost:8082):

  1. Application (иконка кубика) -> Artifactory -> Artifacts
  2. Раскройте дерево: myapp-local -> myapp -> 1.0.0 -> myapp-1.0.0.tar.gz
  3. Кликните на файл: справа панель с размером, автором загрузки (admin) и вкладкой Checksums.

Сделайте скриншот панели файла с контрольными суммами — в отчёт (report/08-ui-artifact.png).

### Сверка: checksum, который хранит Artifactory
$ curl -u admin:*** http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz
{
  "repo" : "myapp-local",
  "path" : "/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "created" : "2026-12-21T11:45:35.408Z",
  "createdBy" : "admin",
  "lastModified" : "2026-12-21T11:45:35.408Z",
  "modifiedBy" : "admin",
  "lastUpdated" : "2026-12-21T11:45:35.662Z",
  "downloadUri" : "http://localhost:8081/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "mimeType" : "application/x-gzip",
  "size" : "206",
  "checksums" : {
    "sha1" : "17afb58d76c55358d6265a60ede503250b712344",
    "md5" : "742ee731d19d1742795ebbc4a097c2a5",
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"
  },
  "originalChecksums" : {
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"
  },
  "uri" : "http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
}

SHA-256 из API: 835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767
Сравните его с суммой на вкладке Checksums в интерфейсе — должны совпадать посимвольно.
```

Скриншот: `screenshots/task08.PNG`

![task08.PNG](screenshots/task08.PNG)

## Задание 09. Скачивание артефакта (PUT -> GET)

Лог: `report/09-download.log`

```
=== report/09-download.log ===
=== Задание 9. Скачивание артефакта ===
Дата: 2026-12-21 06:56:03
Хост: http://localhost:8081

### Шаг 2. Скачиваем
$ curl -u admin:*** -O http://localhost:8081/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz

### Шаг 3. Проверяем
$ ls -la myapp-1.0.0.tar.gz
-rw-rw-r-- 1 root root 206 Dec 21 06:56 myapp-1.0.0.tar.gz

### Шаг 4 (по желанию). Внутрь не распаковывая
$ tar -tzf myapp-1.0.0.tar.gz
./
./main.py
./VERSION

РЕЗУЛЬТАТ: файл скачан тем же URL, что и загрузка (PUT -> GET).
```

## Задание 10. Проверка целостности sha256

Лог: `report/10-verify.log`

```
=== report/10-verify.log ===
=== Задание 10. Проверка целостности (sha256) ===
Дата: 2026-12-21 06:57:09
Хост: http://localhost:8081

### Шаг 1. Сумма скачанного файла
$ shasum -a 256 myapp-1.0.0.tar.gz
835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767  myapp-1.0.0.tar.gz

### Шаг 2. Сумма, которую хранит Artifactory
$ curl -u admin:*** .../api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz | grep sha256
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"

### Сравнение
Локально  : 835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767
На сервере: 835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767
РЕЗУЛЬТАТ: суммы совпали посимвольно — файл доехал целым.

### Шаг 3 (эксперимент). Подменяем файл и считаем снова
$ echo 'кусок мусора' >> myapp-1.0.0.tar.gz && shasum -a 256 myapp-1.0.0.tar.gz
51b463d1061c01ceff1f7d07e02b893eb5699de63eb48f288e223e3961f1adf7  myapp-1.0.0.tar.gz
Сумма изменилась — подмена обнаружена. Целостность работает.

### Восстановление: удаляем испорченный файл и качаем заново
Проверка после восстановления:
835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767  myapp-1.0.0.tar.gz
ОК: снова совпадает с суммой на сервере.
```

## Задание 11. Выпуск версии 1.0.1

Лог: `report/11-new-version.log`

```
=== report/11-new-version.log ===
=== Задание 11. Выпуск новой версии ===
Дата: 2026-12-21 06:58:25
Хост: http://localhost:8081

### Шаг 1. Меняем приложение
1.0.1

### Шаг 2. Собираем архив новой версии
$ tar -czf myapp-1.0.1.tar.gz -C myapp .

### Шаг 3. Публикуем (версия в URL дважды: в пути и в имени файла)
$ curl -u admin:*** -T myapp-1.0.1.tar.gz http://localhost:8081/artifactory/myapp-local/myapp/1.0.1/myapp-1.0.1.tar.gz
{
  "repo" : "myapp-local",
  "path" : "/myapp/1.0.1/myapp-1.0.1.tar.gz",
  "created" : "2026-12-21T11:58:25.924Z",
  "createdBy" : "admin",
  "downloadUri" : "http://localhost:8081/artifactory/myapp-local/myapp/1.0.1/myapp-1.0.1.tar.gz",
  "mimeType" : "application/x-gzip",
  "size" : "213",
  "checksums" : {
    "sha1" : "7598a2e957463ce95c00260c2f7a73c7f0110013",
    "md5" : "9cd2bfcbb463f1cad6ae0e224487a6b0",
    "sha256" : "539bb844cae05ff3eefa892eb20c0dbe8e5192ef91ce5894a7a468063eae7b07"
  },
  "originalChecksums" : {
    "sha256" : "539bb844cae05ff3eefa892eb20c0dbe8e5192ef91ce5894a7a468063eae7b07"
  },
  "uri" : "http://localhost:8081/artifactory/myapp-local/myapp/1.0.1/myapp-1.0.1.tar.gz"
}
HTTP-код: 201

### Шаг 4. Проверяем версии через API (в интерфейсе сделайте скриншот двух версий)
$ curl -u admin:*** .../api/storage/myapp-local/myapp/ | grep uri
    "uri" : "/1.0.0",
    "uri" : "/1.0.1",
  "uri" : "http://localhost:8081/artifactory/api/storage/myapp-local/myapp"

РЕЗУЛЬТАТ: в репозитории две версии, их SHA-256 различаются (содержимое разное).
Скриншот дерева с двумя версиями — в отчёт (report/11-new-version.png).
```

Скриншот: `screenshots/task11.PNG`

![task11.PNG](screenshots/task11.PNG)

## Задание 12. Паспорт артефакта (storage API)

Лог: `report/12-file-info.log`

```
=== report/12-file-info.log ===
=== Задание 12. Паспорт артефакта ===
Дата: 2026-12-21 07:01:17
Хост: http://localhost:8081

### Шаг 1. Информация о файле
$ curl -u admin:*** .../api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz
{
  "repo" : "myapp-local",
  "path" : "/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "created" : "2026-12-21T11:45:35.408Z",
  "createdBy" : "admin",
  "lastModified" : "2026-12-21T11:45:35.408Z",
  "modifiedBy" : "admin",
  "lastUpdated" : "2026-12-21T11:45:35.662Z",
  "downloadUri" : "http://localhost:8081/artifactory/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz",
  "mimeType" : "application/x-gzip",
  "size" : "206",
  "checksums" : {
    "sha1" : "17afb58d76c55358d6265a60ede503250b712344",
    "md5" : "742ee731d19d1742795ebbc4a097c2a5",
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"
  },
  "originalChecksums" : {
    "sha256" : "835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767"
  },
  "uri" : "http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz"
}

В ответе ищем: size, createdBy (admin), created, checksums (sha1/md5/sha256), downloadUri.

### Шаг 3. Информация о папке (список версий)
$ curl -u admin:*** .../api/storage/myapp-local/myapp/
{
  "repo" : "myapp-local",
  "path" : "/myapp",
  "created" : "2026-12-21T11:45:35.604Z",
  "createdBy" : "admin",
  "lastModified" : "2026-12-21T11:45:35.604Z",
  "modifiedBy" : "admin",
  "lastUpdated" : "2026-12-21T11:45:35.604Z",
  "children" : [ {
    "uri" : "/1.0.0",
    "folder" : true
  }, {
    "uri" : "/1.0.1",
    "folder" : true
  } ],
  "uri" : "http://localhost:8081/artifactory/api/storage/myapp-local/myapp"
}

В поле children должны быть обе версии: 1.0.0 и 1.0.1.
РЕЗУЛЬТАТ: умеем получать паспорт любого файла и папки.
```

## Задание 13. Конвейер: извлечение sha256

Лог: `report/13-pipe.log`

```
=== report/13-pipe.log ===
=== Задание 13. Конвейер: достаём sha256 ===
Дата: 2026-12-21 07:02:13
Хост: http://localhost:8081

### Шаг 3. Как это работает
  curl -s -u admin:*** .../api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
    | grep "sha256" | cut -d'"' -f4 | sort -u

  curl  — получает JSON;
  grep "sha256" — оставляет строки с нужным полем;
  cut -d'"' -f4 — режет по кавычкам и берёт 4-й кусок — само значение;
  sort -u — убирает дубль (поле sha256 встречается в checksums и originalChecksums).

### Запуск конвейера
835fbc596861a7831d4c86cef9dbcfb23b824f68a0ed2ecac676dde1d499e767

РЕЗУЛЬТАТ: на экране только значение sha256, без JSON.
Примечание: в настоящих проектах JSON разбирают утилитой jq:
  curl -s ... | jq -r .checksums.sha256
```

## Задание 14. Загрузка с проверкой контрольной суммы (201/409)

Лог: `report/14-checksum.log`

```
=== report/14-checksum.log ===
=== Задание 14. Загрузка с проверкой суммы ===
Дата: 2026-12-21 07:03:34
Хост: http://localhost:8081

### Шаг 1. Считаем сумму архива
$ shasum -a 256 myapp-1.0.1.tar.gz
539bb844cae05ff3eefa892eb20c0dbe8e5192ef91ce5894a7a468063eae7b07

### Шаг 3. Загрузка с ВЕРНОЙ суммой (заголовок X-Checksum-Sha256)
$ curl -u admin:*** -T myapp-1.0.1.tar.gz -H "X-Checksum-Sha256: <сумма>" http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz
HTTP-код: 201   (ожидаем 201 — файл принят)

### Шаг 4. Загрузка со СЛОМАННОЙ суммой
$ curl -u admin:*** -T myapp-1.0.1.tar.gz -H "X-Checksum-Sha256: 0000" http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz
HTTP-код: 409   (ожидаем 409 — несовпадение контрольной суммы)

{
  "errors" : [ {
    "status" : 409,
    "message" : "Checksum policy 'LocalRepoChecksumPolicy: CLIENT' rejected the artifact 'myapp-local:myapp/1.0.1-checked/myapp-1.0.1.tar.gz'. Checksums info: ChecksumsInfo{checksums={SHA-1=ChecksumInfo{type=SHA-1, original='null', actual='7598a2e957463ce95c00260c2f7a73c7f0110013'}, MD5=ChecksumInfo{type=MD5, original='null', actual='9cd2bfcbb463f1cad6ae0e224487a6b0'}, SHA-256=ChecksumInfo{type=SHA-256, original='0000', actual='539bb844cae05ff3eefa892eb20c0dbe8e5192ef91ce5894a7a468063eae7b07'}}}"
  } ]
}

### Проверяем: в хранилище лежит файл с ХОРОШЕЙ суммой
$ curl -u admin:*** .../api/storage/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz | grep sha256
На сервере: 539bb844cae05ff3eefa892eb20c0dbe8e5192ef91ce5894a7a468063eae7b07
РЕЗУЛЬТАТ: на сервере именно исходная сумма — битый файл не принят.

ИТОГ: верная сумма -> 201, неверная -> 409. Так CI ловит файлы, побившиеся при передаче.
```

## Задание 15. Поиск по хранилищу (AQL)

Лог: `report/15-aql.log`

```
=== report/15-aql.log ===
=== Задание 15. Поиск по хранилищу (AQL) ===
Дата: 2026-12-21 07:04:20
Хост: http://localhost:8081

### Шаг 1. Все файлы myapp в репозитории
$ curl -u admin:*** -X POST -H 'Content-Type: text/plain' \
     -d 'items.find({"repo": "myapp-local", "name": {"$match": "myapp*"}})' \
     http://localhost:8081/artifactory/api/search/aql

{
"results" : [ {
  "repo" : "myapp-local",
  "path" : "myapp/1.0.0",
  "name" : "myapp-1.0.0.tar.gz",
  "type" : "file",
  "size" : 206,
  "created" : "2026-12-21T11:45:35.408Z",
  "created_by" : "admin",
  "modified" : "2026-12-21T11:45:35.408Z",
  "modified_by" : "admin",
  "updated" : "2026-12-21T11:45:35.662Z"
},{
  "repo" : "myapp-local",
  "path" : "myapp/1.0.1",
  "name" : "myapp-1.0.1.tar.gz",
  "type" : "file",
  "size" : 213,
  "created" : "2026-12-21T11:58:25.924Z",
  "created_by" : "admin",
  "modified" : "2026-12-21T11:58:25.924Z",
  "modified_by" : "admin",
  "updated" : "2026-12-21T11:58:25.954Z"
},{
  "repo" : "myapp-local",
  "path" : "myapp/1.0.1-checked",
  "name" : "myapp-1.0.1.tar.gz",
  "type" : "file",
  "size" : 213,
  "created" : "2026-12-21T12:03:34.384Z",
  "created_by" : "admin",
  "modified" : "2026-12-21T12:03:34.384Z",
  "modified_by" : "admin",
  "updated" : "2026-12-21T12:03:34.406Z"
} ],
"range" : {
  "start_pos" : 0,
  "end_pos" : 3,
  "total" : 3
}
}


### Шаг 2. Только версия 1.0.0 (условие по пути)
$ items.find({"repo": "myapp-local", "path": {"$match": "myapp/1.0.0*"}})

{
"results" : [ {
  "repo" : "myapp-local",
  "path" : "myapp/1.0.0",
  "name" : "myapp-1.0.0.tar.gz",
  "type" : "file",
  "size" : 206,
  "created" : "2026-12-21T11:45:35.408Z",
  "created_by" : "admin",
  "modified" : "2026-12-21T11:45:35.408Z",
  "modified_by" : "admin",
  "updated" : "2026-12-21T11:45:35.662Z"
} ],
"range" : {
  "start_pos" : 0,
  "end_pos" : 1,
  "total" : 1
}
}


РЕЗУЛЬТАТ: второй запрос возвращает ровно один файл — myapp/1.0.0/myapp-1.0.0.tar.gz.
Этот AQL-запрос — в отчёт.
```

## Выводы

1. Стенд развёрнут через docker compose: сеть, тома и контейнеры Artifactory подняты и проверены (`docker compose ps` — статус Up).
2. Онбординг OSS-версии требует смены стандартного пароля admin до начала работы.
3. Локальный Generic-репозиторий `myapp-local` создан через UI и подтверждён через API (`/api/repositories`).
4. Полный жизненный цикл артефакта пройден: сборка (tar.gz) -> публикация (201) -> скачивание -> сверка SHA-256.
5. Целостность подтверждена в обе стороны: при скачивании (задание 10) и при загрузке через checksum policy (задание 14: верная сумма -> 201, испорченная -> 409).
6. Метаданные артефактов доступны машиночитаемо: storage API (паспорт файла) и AQL (поиск по репозиторию, пути и маске имени).

