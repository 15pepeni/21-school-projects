#!/bin/bash

if [ $# -ne 6 ]; then
    echo "Ошибка: необходимо 6 параметров"
    echo "Пример: $0 /opt/test 4 az 5 az.az 3kb"
    exit 1
fi

ABS_PATH=$1
NUM_FOLDERS=$2
FOLDER_LETTERS=$3
NUM_FILES=$4
FILE_NAME_EXT=$5
FILE_SIZE=$6

if [[ ! "$ABS_PATH" =~ ^/ ]]; then
    echo "Ошибка: параметр 1 должен быть абсолютным путем (начинаться с /)"
    exit 1
fi

if ! [[ "$NUM_FOLDERS" =~ ^[0-9]+$ ]] || [ "$NUM_FOLDERS" -lt 1 ]; then
    echo "Ошибка: параметр 2 должен быть положительным целым числом"
    exit 1
fi

if ! [[ "$FOLDER_LETTERS" =~ ^[a-zA-Z]+$ ]] || [ ${#FOLDER_LETTERS} -gt 7 ]; then
    echo "Ошибка: параметр 3 должен содержать только буквы A-Z/a-z (не более 7 знаков)"
    exit 1
fi

if ! [[ "$NUM_FILES" =~ ^[0-9]+$ ]] || [ "$NUM_FILES" -lt 1 ]; then
    echo "Ошибка: параметр 4 должен быть положительным целым числом"
    exit 1
fi

if [[ ! "$FILE_NAME_EXT" =~ ^[a-zA-Z]+\.[a-zA-Z]+$ ]]; then
    echo "Ошибка: параметр 5 должен быть в формате 'имя.расширение'"
    exit 1
fi

FILE_NAME=$(echo "$FILE_NAME_EXT" | cut -d. -f1)
FILE_EXT=$(echo "$FILE_NAME_EXT" | cut -d. -f2)

if [ ${#FILE_NAME} -gt 7 ] || [ ${#FILE_EXT} -gt 3 ]; then
    echo "Ошибка: имя файла не более 7 знаков, расширение не более 3 знаков"
    exit 1
fi

if ! [[ "$FILE_NAME" =~ ^[a-zA-Z]+$ ]] || ! [[ "$FILE_EXT" =~ ^[a-zA-Z]+$ ]]; then
    echo "Ошибка: имя и расширение должны содержать только буквы A-Z/a-z"
    exit 1
fi

if ! [[ "$FILE_SIZE" =~ ^[0-9]+kb$ ]]; then
    echo "Ошибка: параметр 6 должен быть в формате 'Nkb' (N - число)"
    exit 1
fi

SIZE_NUM=$(echo "$FILE_SIZE" | sed 's/kb//')
if [ "$SIZE_NUM" -lt 1 ] || [ "$SIZE_NUM" -gt 100 ]; then
    echo "Ошибка: размер файла должен быть от 1 до 100 кб"
    exit 1
fi

if [ ! -d "$ABS_PATH" ]; then
    echo "Путь $ABS_PATH не существует. Создаю..."
    mkdir -p "$ABS_PATH" 2>/dev/null
    if [ $? -ne 0 ]; then
        echo "Ошибка: не удалось создать директорию $ABS_PATH"
        exit 1
    fi
fi

if [ ! -w "$ABS_PATH" ]; then
    echo "Ошибка: нет прав на запись в $ABS_PATH"
    exit 1
fi

SCRIPT_DIR=$(dirname "$0")
source "$SCRIPT_DIR/generator.sh"

LOG_FILE="$ABS_PATH/creation_log_$(date +%Y%m%d_%H%M%S).txt"
echo "Лог создания файлов и папок" > "$LOG_FILE"
echo "Время запуска: $(date)" >> "$LOG_FILE"
echo "----------------------------------------" >> "$LOG_FILE"

generate_folders_and_files "$ABS_PATH" "$NUM_FOLDERS" "$FOLDER_LETTERS" "$NUM_FILES" "$FILE_NAME" "$FILE_EXT" "$SIZE_NUM" "$LOG_FILE"

echo "Готово! Лог сохранен в: $LOG_FILE"