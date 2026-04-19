#!/bin/bash

echo "=== Запуск интеграционного теста ==="


RESULT=$(echo "hello world docker" | laba1)

echo "Результат работы программы: $RESULT"

# Проверяем, есть ли в выводе цифра 3
if [[ "$RESULT" == *"3"* ]]; then
    echo " Тест пройден! Программа работает корректно."
    exit 0  
else
    echo " Тест провален! Ожидалось 3 слова."
    exit 1  
fi
