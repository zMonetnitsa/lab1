#!/bin/bash
set -e # Остановить скрипт при любой ошибке

echo " Начало сборки..."
cd src
make clean
make
echo " Сборка успешна!"
