#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Ошибка: нужен 1 параметр"
    exit 1
fi

DIR="$1"

if [ ! -d "$DIR" ]; then
    echo "Ошибка: директория '$DIR' не существует"
    exit 1
fi

if [[ "$DIR" != */ ]]; then
    echo "Ошибка: путь должен заканчиваться знаком '/'"
    exit 1
fi

START_TIME=$(date +%s.%N)

chmod +x info.sh
source ./info.sh "$DIR"

END_TIME=$(date +%s.%N)
difference=$(echo "$END_TIME - $START_TIME" | bc)
printf "Script execution time (in seconds) = %.1f\n" $difference



