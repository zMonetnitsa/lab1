CC = gcc
CFLAGS = -Wall -O2
TARGET = laba1
SRC = main.c

GCC_PKG = gcc
LIBC_DEV_PKG = libc6-dev

.PHONY: all check-deps clean install uninstall

all: check-deps $(TARGET)

check-deps:

	@if ! command -v $(CC) >/dev/null 2>&1; then \
	echo "Компилятор $(CC) не найден. Попытка установки..."; \
	if command -v apt >/dev/null 2>&1; then \
 	sudo apt update && sudo apt install -y $(GCC_PKG); \
 	else \
	echo "ОШИБКА: apt не доступен. Установите $(CC) вручную."; \
	exit 1; \
	fi; \
	fi
	
	@echo '#include <stdio.h>' | $(CC) -x c - -c -o /dev/null 2>/dev/null || { \
	echo "Библиотеки разработки не найдены. Попытка установки..."; \
	if command -v apt >/dev/null 2>&1; then \
	sudo apt update && sudo apt install -y $(LIBC_DEV_PKG); \
	else \
	echo "ОШИБКА: apt не доступен. Установите $(LIBC_DEV_PKG) вручную."; \
	exit 1; \
	fi; \
 }	
	@echo "Все зависимости найдены."

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

clean:
	rm -f $(TARGET)

install: $(TARGET)
	sudo install -m 755 $(TARGET) /usr/bin/$(TARGET)

uninstall:
	sudo rm -f /usr/bin/$(TARGET)
