#!/bin/bash

analyze_mode1() {
    local log_files=$1

    
    awk '
    {
        # Извлекаем код ответа (9-е поле)
        status_code = $9
        
        # Сохраняем всю строку вместе с кодом для сортировки
        print status_code "|" $0
    }
    ' $log_files | sort -n -t'|' -k1 | awk -F'|' '
    {
        # Выводим без добавленного кода в начале
        print $2
    }
    '
}

analyze_mode2() {
    local log_files=$1
    
    awk '
    {
        ip = $1
        # Проверка, что IP действительно похож на IP (содержит точки и цифры)
        if (ip ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) {
            ips[ip] = 1
        }
    }
    END {
        # Сортируем IP для красивого вывода
        n = asorti(ips, sorted_ips)
        for (i = 1; i <= n; i++) {
            print sorted_ips[i]
        }
        print "\nВсего уникальных IP: " n
    }
    ' $log_files
}

analyze_mode3() {
    local log_files=$1
    
    awk '
    {
        status_code = $9
        
        # Проверяем, является ли код ошибкой (4xx или 5xx)
        if (status_code ~ /^4[0-9][0-9]$/ || status_code ~ /^5[0-9][0-9]$/) {
            # Выводим всю строку
            print $0
            error_count++
        }
    }
    END {
        print "\n----------------------------------------"
        print "Всего ошибочных запросов: " error_count
    }
    ' $log_files
}

analyze_mode4() {
    local log_files=$1
    
    awk '
    {
        status_code = $9
        ip = $1
        
        # Проверяем, является ли код ошибкой (4xx или 5xx) и IP корректный
        if ((status_code ~ /^4[0-9][0-9]$/ || status_code ~ /^5[0-9][0-9]$/) && ip ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) {
            error_ips[ip] = 1
            error_count++
        }
    }
    END {
        # Сортируем IP для красивого вывода
        n = asorti(error_ips, sorted_ips)
        for (i = 1; i <= n; i++) {
            print sorted_ips[i]
        }
        print "\n----------------------------------------"
        print "Всего уникальных IP с ошибками: " n
        print "Всего ошибочных запросов: " error_count
    }
    ' $log_files
}

analyze_stats() {
    local log_files=$1
    
    echo "Статистика по кодам ответов:"
    echo "----------------------------------------"
    
    awk '
    {
        status_code = $9
        codes[status_code]++
        total++
    }
    END {
        n = asorti(codes, sorted_codes)
        for (i = 1; i <= n; i++) {
            code = sorted_codes[i]
            count = codes[code]
            percent = (count / total) * 100
            printf "  %s: %d (%.1f%%)\n", code, count, percent
        }
        print "----------------------------------------"
        print "Всего запросов: " total
    }
    ' $log_files
}