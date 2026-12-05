#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"

source "$SCRIPT_DIR/cleaner.sh"

if [ $# -ne 1 ]; then
    echo "Ошибка: нужен только 1 параметр"
    echo "  1 - очистка по лог-файлу"
    echo "  2 - очистка по дате и времени"
    echo "  3 - очистка по маске"
    exit 1
fi

if [[ ! $1 =~ ^[1-3]$ ]]; then
    echo "Ошибка: параметр должен быть от 1 до 3"
    exit 1
fi

path_necessary="$(pwd)/../02/info.log"

if [ ! -f "$path_necessary" ]; then
    echo "Ошибка: лог-файл не найден: $path_necessary"
    echo "Сначала запусти Part 2 для создания лога"
    exit 1
fi

case $1 in
    1) delete_by_logfile ;;
    2) delete_by_date_and_time ;;
    3) delete_by_mask ;;
esac