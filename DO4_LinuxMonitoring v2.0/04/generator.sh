#!/bin/bash

#200 OK — запрос успешно выполнен. 
#201 Created — запрос выполнен успешно, и в результате создан новый ресурс. Обычно это ответ, отправляемый на запросы POST или PUT. 
#400 Bad Request — сервер не может обработать запрос из-за ошибки клиента. 
#401 Unauthorized — запрос не выполнен, так как отсутствуют действительные учётные данные. 
#403 Forbidden — сервер понял запрос, но отказался его выполнить. 
#404 Not Found — сервер не обнаружил ресурс. 
#500 Internal Server Error — внутренняя ошибка сервера. 
#501 Not Implemented — сервер не поддерживает метод запроса и не знает, как его обработать. 
#502 Bad Gateway — вышестоящий сервер отправил недействительный ответ. 
#503 Service Unavailable — сервер пока не может обрабатывать запросы — например, из-за технических работ.

generate_random_ip() {
    local octet1=$((1 + RANDOM % 223))
    local octet2=$((0 + RANDOM % 255))
    local octet3=$((0 + RANDOM % 255))
    local octet4=$((1 + RANDOM % 254))
    echo "$octet1.$octet2.$octet3.$octet4"
}

generate_random_status() {
    local statuses=(
        "200:70"
        "201:10"
        "400:5"
        "401:3"
        "403:2"
        "404:5"
        "500:2"
        "501:1"
        "502:1"
        "503:1"
    )
    
    local total_weight=0
    for item in "${statuses[@]}"; do
        local weight="${item#*:}"
        total_weight=$((total_weight + weight))
    done
    
    local random=$((RANDOM % total_weight))
    local current=0
    
    for item in "${statuses[@]}"; do
        local code="${item%:*}"
        local weight="${item#*:}"
        current=$((current + weight))
        if [ $random -lt $current ]; then
            echo "$code"
            return
        fi
    done
    
    echo "200"
}

generate_random_method() {
    local methods=("GET" "POST" "PUT" "PATCH" "DELETE")
    local weights=(60 20 5 5 10)
    
    local total=100
    local random=$((RANDOM % total))
    local current=0
    
    for i in "${!methods[@]}"; do
        current=$((current + weights[i]))
        if [ $random -lt $current ]; then
            echo "${methods[i]}"
            return
        fi
    done
    
    echo "GET"
}

generate_random_url() {
    local paths=(
        "/" 
        "/index.html" 
        "/about" 
        "/contact" 
        "/api/v1/users" 
        "/api/v1/products" 
        "/images/logo.png" 
        "/css/style.css" 
        "/js/script.js" 
        "/admin" 
        "/login" 
        "/register" 
        "/dashboard" 
        "/profile" 
        "/settings"
        "/download/file.zip"
        "/search?q=test"
        "/category/news"
        "/blog/post-123"
        "/docs/api.html"
    )
    
    echo "${paths[$((RANDOM % ${#paths[@]}))]}"
}

generate_random_user_agent() {
    local agents=(
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120.0.0.0 Safari/537.36"
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Edge/120.0.0.0 Safari/537.36"
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 Chrome/120.0.0.0 Safari/537.36"
        "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/120.0.0.0 Safari/537.36"
        "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 Version/17.0 Mobile/15E148 Safari/604.1"
        "Mozilla/5.0 (iPad; CPU OS 17_0 like Mac OS X) AppleWebKit/605.1.15 Version/17.0 Mobile/15E148 Safari/604.1"
        "Mozilla/5.0 (Windows NT 10.0; rv:109.0) Gecko/20100101 Firefox/121.0"
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 Version/17.0 Safari/605.1.15"
        "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)"
        "Mozilla/5.0 (compatible; YandexBot/3.0; +http://yandex.com/bots)"
        "curl/7.68.0"
        "Wget/1.20.3"
        "Go-http-client/1.1"
        "Python-urllib/3.9"
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:109.0) Gecko/20100101 Firefox/115.0"
        "Opera/9.80 (Windows NT 6.0) Presto/2.12.388 Version/12.14"
    )
    
    echo "${agents[$((RANDOM % ${#agents[@]}))]}"
}

generate_timestamp_for_day() {
    local day_offset=$1
    local base_time=$(( $(date +%s) - day_offset * 86400 ))
    local hour=$((RANDOM % 24))
    local minute=$((RANDOM % 60))
    local second=$((RANDOM % 60))
    
    local timestamp=$((base_time + hour*3600 + minute*60 + second))
    date -d "@$timestamp" "+%d/%b/%Y:%H:%M:%S %z"
}

generate_log_line() {
    local ip=$(generate_random_ip)
    local status=$(generate_random_status)
    local method=$(generate_random_method)
    local url=$(generate_random_url)
    local user_agent=$(generate_random_user_agent)
    local date_str=$1
    local bytes=$((RANDOM % 50000 + 100))
    
    local referer="-"
    if [ $((RANDOM % 3)) -eq 0 ]; then
        referer="http://$(generate_random_ip)/"
    fi
    
    echo "$ip - - [$date_str] \"$method $url HTTP/1.1\" $status $bytes \"$referer\" \"$user_agent\""
}

generate_log_for_day() {
    local day_offset=$1
    local log_dir=$2
    
    local num_entries=$((100 + RANDOM % 901))
    
    local log_date=$(date -d "-$day_offset days" "+%Y%m%d")
    local log_file="$log_dir/nginx_log_${log_date}.log"
    
    echo "Генерация лога за $(date -d "-$day_offset days" '+%Y-%m-%d') (${num_entries} записей)..."
    
    local temp_file="/tmp/nginx_temp_$$.txt"
    
    for ((i=0; i<num_entries; i++)); do
        local timestamp=$(generate_timestamp_for_day $day_offset)
        echo "$timestamp|$(generate_log_line "$timestamp")" >> "$temp_file"
    done
    
    sort -t'|' -k1 "$temp_file" | cut -d'|' -f2 > "$log_file"
    
    rm -f "$temp_file"
    
    echo "  -> Сохранен в: $log_file (записей: $(wc -l < "$log_file"))"
}