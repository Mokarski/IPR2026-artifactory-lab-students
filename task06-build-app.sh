#!/usr/bin/env bash
# Задание 6. Приложение и архив
source "$(dirname "$0")/config.sh"
start_log "06-build-app.log" "Задание 6. Собираем приложение и архив"

echo "### Шаг 2. Создаём приложение"
mkdir -p task06-build-app/myapp
echo "print('hello from myapp')" > task06-build-app/myapp/main.py
echo "1.0.0" > task06-build-app/myapp/VERSION
echo "Созданы файлы:"
ls -la task06-build-app/myapp

echo
echo "### Шаг 3. Упаковка"
echo "\$ tar -czf myapp-1.0.0.tar.gz -C myapp ."
tar -czf task06-build-app/myapp-1.0.0.tar.gz -C task06-build-app/myapp . || { echo "ОШИБКА tar"; exit 1; }

echo
echo "### Шаг 4. Проверка архива"
echo "\$ ls -la myapp-1.0.0.tar.gz"
ls -la task06-build-app/myapp-1.0.0.tar.gz
echo
echo "\$ tar -tzf myapp-1.0.0.tar.gz"
tar -tzf task06-build-app/myapp-1.0.0.tar.gz
echo
echo "РЕЗУЛЬТАТ: архив создан, внутри ./main.py и ./VERSION."
