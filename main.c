#include <stdio.h>
#include <string.h>
#include <ctype.h>


int is_word_char(char c) {
    
    if (isspace((unsigned char)c)) return 0;
    
    
    if (isdigit((unsigned char)c)) return 0;
    
   
    const char *punctuation = ".,!?;:-()[]{}\"'@#$%^&*|\\/<>";
    for (int i = 0; punctuation[i] != '\0'; i++) {
        if (c == punctuation[i]) return 0;
    }

    return 1;
}

int count_words(const char *str) {
    if (str == NULL) return 0;

    int count = 0;
    int in_word = 0; 

    for (int i = 0; str[i] != '\0'; i++) {
        
        if (is_word_char(str[i])) {
            if (!in_word) {
                in_word = 1;
                count++;
            }
        } else {
            in_word = 0;
        }
    }
    return count;
}

int is_valid_input(const char *str) {
    if (str == NULL) return 0;
    while (*str) {
        if (!isspace((unsigned char)*str)) {
            return 1; 
        }
        str++;
    }
    return 0; 
}

int main() {

    char buffer[256];

    printf("Введите строку: ");

    if (fgets(buffer, sizeof(buffer), stdin) == NULL) {
        return 0; 
    }

    buffer[strcspn(buffer, "\n")] = 0; 

    if (!is_valid_input(buffer)) {
        printf("Ошибка: Введена пустая строка или только пробелы!\n");
        return 1;
    }

    int result = count_words(buffer);

    printf("\nВведенная строка: \"%s\"\n", buffer);
    
    if (result == 0) {
        printf("Результат: 0 слов.\n");
        printf(" Нет букв .\n");
    } else {
        printf("Количество слов: %d\n", result);
    }

    return 0;
}
