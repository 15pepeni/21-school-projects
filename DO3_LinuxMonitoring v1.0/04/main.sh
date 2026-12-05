#!/bin/bash

source config.conf

is_valid_color() {
    [[ "$1" =~ ^[1-6]$ ]]
}

Start() {
    chmod +x info.sh color.sh
    export text="$column1_font_color"
    export textAfter="$column2_font_color"
    export back="$column1_background"
    export backAfter="$column2_background"
    ./info.sh
}

flag=0
default_used=0

if [[ -z $column1_background ]]; then
    column1_background="default"
    default_used=1
fi

if [[ -z $column1_font_color ]]; then
    column1_font_color="default"
    default_used=1
fi

if [[ -z $column2_background ]]; then
    column2_background="default"
    default_used=1
fi

if [[ -z $column2_font_color ]]; then
    column2_font_color="default"
    default_used=1
fi

valid=1
if [[ "$column1_background" != "default" ]] && ! is_valid_color "$column1_background"; then
    echo "Ошибка: column1_background должен быть от 1 до 6"
    valid=0
fi
if [[ "$column1_font_color" != "default" ]] && ! is_valid_color "$column1_font_color"; then
    echo "Ошибка: column1_font_color должен быть от 1 до 6"
    valid=0
fi
if [[ "$column2_background" != "default" ]] && ! is_valid_color "$column2_background"; then
    echo "Ошибка: column2_background должен быть от 1 до 6"
    valid=0
fi
if [[ "$column2_font_color" != "default" ]] && ! is_valid_color "$column2_font_color"; then
    echo "Ошибка: column2_font_color должен быть от 1 до 6"
    valid=0
fi

if [ $valid -eq 0 ]; then
    exit 1
fi

if [[ "$column1_background" != "default" && "$column1_font_color" != "default" ]]; then
    if [ "$column1_background" = "$column1_font_color" ]; then
        echo "Ошибка: фон и шрифт Column 1 не должны совпадать"
        exit 1
    fi
fi

if [[ "$column2_background" != "default" && "$column2_font_color" != "default" ]]; then
    if [ "$column2_background" = "$column2_font_color" ]; then
        echo "Ошибка: фон и шрифт Column 2 не должны совпадать"
        exit 1
    fi
fi

Start