# Имя компилятора
CC = gcc
# Флаги: -Wall (предупреждения), -O2 (оптимизация)
CFLAGS = -Wall -O2
# Имя итоговой программы
TARGET = laba1
# Исходный файл
SRC = main.c

# --- ПРОВЕРКА ЗАВИСИМОСТЕЙ (Требование задания) ---

# 1. Проверка наличия компилятора GCC
# Если команда 'which gcc' ничего не вернет, выведем ошибку
ifeq ($(shell which $(CC)),)
    $(error ОШИБКА: Компилятор $(CC) не найден! Установите его: sudo apt install build-essential)
endif

# 2. Проверка наличия заголовочных файлов (stdlib.h, stdio.h и т.д.)
# Пробуем скомпилировать пустой тестовый файл. Если ошибка — значит нет libc6-dev
$(info Проверка наличия необходимых библиотек разработки...)
TEST_COMPILE := $(shell echo '#include <stdio.h>' | $(CC) -x c - -c -o /dev/null 2>/dev/null; echo $$?)
ifneq ($(TEST_COMPILE), 0)
    $(error ОШИБКА: Библиотеки разработки (libc6-dev) не найдены! Установите их: sudo apt install libc6-dev)
endif

$(info Все зависимости найдены. Начинаем сборку...)

# --- ПРАВИЛА СБОРКИ ---

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

# Правило для очистки (удаляет программу)
clean:
	rm -f $(TARGET)

# Правило для установки (копирует программу в /usr/bin)
install: $(TARGET)
	install -m 755 $(TARGET) /usr/bin/$(TARGET)

# Правило для удаления из системы
uninstall:
	rm -f /usr/bin/$(TARGET)

.PHONY: all clean install uninstall
