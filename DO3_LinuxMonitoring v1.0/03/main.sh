#!/bin/bash

if [ "$#" != 4 ] ; then 
    echo "Нужно 4 параметра" 
    exit 1
fi

# Проверка, что все параметры числа от 1 до 6
for param in "$1" "$2" "$3" "$4"; do
    if ! [[ "$param" =~ ^[1-6]$ ]]; then
        echo "Ошибка: параметры должны быть числами от 1 до 6"
        exit 1
    fi
done

if [ "$1" = "$2" ] || [ "$3" = "$4" ] ; then
    echo "Ошибка: цвета фона и шрифта одного столбца не должны совпадать"
    echo "Вызовите скрипт повторно с другими параметрами"
    exit 1
fi

chmod +x info.sh color.sh
export text="$2"
export textAfter="$4"
export back="$1"
export backAfter="$3"
./info.sh




