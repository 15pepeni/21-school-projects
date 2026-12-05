#!/bin/bash

delete_by_logfile() {
    echo "Очистка по лог-файлу начинается"

    if [ ! -f "$path_necessary" ]; then
        echo "Ошибка: лог-файл не найден"
        return 1
    fi

    local file_count=0
    local dir_count=0

    while IFS= read -r line; do
        if [[ "$line" =~ ^"Путь к файлу: "(.*) ]]; then
            local file_path="${BASH_REMATCH[1]}"
            if [ -f "$file_path" ]; then
                rm -f "$file_path" 2>/dev/null && ((file_count++))
                echo "Удалён файл: $file_path"
            fi
        elif [[ "$line" =~ ^"Путь к папке: "(.*) ]]; then
            local dir_path="${BASH_REMATCH[1]}"
            if [ -d "$dir_path" ]; then
                rm -rf "$dir_path" 2>/dev/null && ((dir_count++))
                echo "Удалена папка: $dir_path"
            fi
        fi
    done < "$path_necessary"

    > "$path_necessary"

    echo "Удалено папок: $dir_count"
    echo "Очистка по лог-файлу завершена"
}

delete_by_mask() {
    echo "Очистка по маске начинается"

    echo -e "Введите маску в формате azzzz_145555:"
    read mask

    if [ -z "$mask" ]; then
        echo "Ошибка: маска не может быть пустой"
        return 1
    fi

    local dir_count=$(sudo find / -type d -name "$mask" 2>/dev/null | wc -l)
    local file_count=$(sudo find / -type f -name "$mask.*" 2>/dev/null | wc -l)

    sudo find / -type d -name "$mask" -exec rm -rf {} \; 2>/dev/null
    sudo find / -type f -name "$mask.*" -exec rm -f {} \; 2>/dev/null

    echo "Удалено папок: $dir_count"
    echo "Очистка по маске завершена"
}

delete_by_date_and_time() {
    echo "Очистка по дате и времени начинается"

    echo -e "Введите начальное время (ГГГГ-ММ-ДД ЧЧ:ММ:СС):"
    read start
    echo -e "Введите конечное время (ГГГГ-ММ-ДД ЧЧ:ММ:СС):"
    read end

    if [ -z "$start" ] || [ -z "$end" ]; then
        echo "Ошибка: время не может быть пустым"
        return 1
    fi

    local file_count=$(sudo find / -type f -newermt "$start" ! -newermt "$end" 2>/dev/null | wc -l)

    sudo find / -type f -newermt "$start" ! -newermt "$end" -exec rm -f {} \; 2>/dev/null
    sudo find / -type d -empty -delete 2>/dev/null

    echo "Удалено файлов: $file_count"
    echo "Очистка по дате и времени завершена"
}