#!/bin/bash
set -e

echo " Сборка DEB пакета..."

# Создаем временную структуру для пакета
BUILD_DIR="deb_build"
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/DEBIAN
mkdir -p $BUILD_DIR/usr/bin

# Копируем бинарник из src
cp src/laba1 $BUILD_DIR/usr/bin/
chmod 755 $BUILD_DIR/usr/bin/laba1

# Копируем файл control из корня (или из папки DEBIAN, если она в корне)
# В твоей структуре DEBIAN лежит в корне, копируем оттуда
cp DEBIAN/control $BUILD_DIR/DEBIAN/control

# Собираем пакет
dpkg-deb --build $BUILD_DIR lab1-alena_1.0.0_amd64.deb

echo " Пакет собран: lab1-alena_1.0.0_amd64.deb"
