#!/bin/bash

check_params() {
    if [ $# -ne 3 ]; then
        echo "Ошибка: нужно 3 параметра"
        echo "Пример: ./main.sh az az.az 3Mb"
        return 1
    fi

    if [[ ! "$1" =~ ^[A-Za-z]{1,7}$ ]]; then
        echo "Ошибка: 1-й параметр — только буквы A-Z, длина не более 7 символов"
        return 1
    fi

    if [[ ! "$2" =~ ^[A-Za-z]{1,7}\.[A-Za-z]{1,3}$ ]]; then
        echo "Ошибка: 2-й параметр — имя.расширение (только буквы, имя ≤7, расширение ≤3)"
        return 1
    fi

    if [[ ! "$3" =~ (^[1-9][0-9]?|100)Mb$ ]]; then
        echo "Ошибка: размер файла должен быть от 1 до 100 Мб (например 3Mb)"
        return 1
    fi

    check_free_space
}

check_free_space() {
    local free_space=$(df --output=avail / | tail -n 1)
    if [[ $free_space -lt $((1024*1024)) ]]; then
        echo "Ошибка: свободного места меньше 1 ГБ" >&2
        exit 1
    fi
}