#!/bin/bash

check_free_space() {
    local available_kb=$(df / | awk 'NR==2 {print $4}')
    local available_mb=$((available_kb / 1024))
    
    if [ "$available_mb" -le 1024 ]; then
        echo "Остановка: свободного места осталось менее 1 ГБ" | tee -a "$LOG_FILE"
        exit 0
    fi
}

generate_name() {
    local letters=$1
    local min_len=4
    local len=$((min_len + RANDOM % 30)) 
    
    local name=""
    local letter_count=${#letters}
    
    for ((i=0; i<letter_count; i++)); do
        name="${name}${letters:$i:1}"
    done
    
    local remaining=$((len - letter_count))
    for ((i=0; i<remaining; i++)); do
        local pos=$((RANDOM % letter_count))
        name="${name}${letters:$pos:1}"
    done
    
    local date_suffix=$(date +"%d%m%y")
    echo "${name}_${date_suffix}"
}

generate_filename() {
    local name_letters=$1
    local ext_letters=$2
    
    local min_len=4
    local name_len=$((min_len + RANDOM % 30))
    local ext_len=$((1 + RANDOM % ${#ext_letters}))
    
    local name=""
    for ((i=0; i<${#name_letters}; i++)); do
        name="${name}${name_letters:$i:1}"
    done
    local remaining=$((name_len - ${#name_letters}))
    for ((i=0; i<remaining; i++)); do
        local pos=$((RANDOM % ${#name_letters}))
        name="${name}${name_letters:$pos:1}"
    done
    
    local ext=""
    for ((i=0; i<ext_len && i<${#ext_letters}; i++)); do
        ext="${ext}${ext_letters:$i:1}"
    done
    
    local date_suffix=$(date +"%d%m%y")
    echo "${name}_${date_suffix}.${ext}"
}

generate_folders_and_files() {
    local base_path=$1
    local num_folders=$2
    local folder_letters=$3
    local num_files=$4
    local file_name_letters=$5
    local file_ext_letters=$6
    local file_size_kb=$7
    local log_file=$8
    
    echo "Начинаю создание $num_folders папок..." | tee -a "$log_file"
    
    local folders_created=0
    
    for ((i=0; i<num_folders; i++)); do
        check_free_space "$log_file"
        
        local folder_name=$(generate_name "$folder_letters")
        local folder_path="$base_path/$folder_name"
        
        mkdir -p "$folder_path" 2>/dev/null
        if [ $? -ne 0 ]; then
            echo "Ошибка: не удалось создать папку $folder_path" | tee -a "$log_file"
            continue
        fi
        
        echo "Создана папка: $folder_path" >> "$log_file"
        
        local files_created=0
        for ((j=0; j<num_files; j++)); do
            check_free_space "$log_file"
            
            local file_name=$(generate_filename "$file_name_letters" "$file_ext_letters")
            local file_path="$folder_path/$file_name"
            
            dd if=/dev/zero of="$file_path" bs=1024 count="$file_size_kb" 2>/dev/null
            if [ $? -eq 0 ]; then
                echo "Файл: $file_path | Размер: ${file_size_kb}KB | Дата: $(date '+%Y-%m-%d %H:%M:%S')" >> "$log_file"
                ((files_created++))
            else
                echo "Ошибка создания файла: $file_path" >> "$log_file"
            fi
        done
        
        echo "В папке $folder_name создано $files_created файлов" >> "$log_file"
        ((folders_created++))
    done
    
    echo "Всего создано папок: $folders_created" | tee -a "$log_file"
}