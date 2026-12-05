#!/bin/bash


if [ $# -ne 1 ]; then
    echo "Ошибка: необходимо 1 параметр"
    echo ""
    echo "Параметры:"
    echo "  1 - Все записи, отсортированные по коду ответа"
    echo "  2 - Все уникальные IP, встречающиеся в записях"
    echo "  3 - Все запросы с ошибками (код ответа 4xx или 5xx)"
    echo "  4 - Все уникальные IP среди ошибочных запросов"
    echo ""
    echo "Пример: $0 1"
    exit 1
fi

MODE=$1

if ! [[ "$MODE" =~ ^[1234]$ ]]; then
    echo "Ошибка: параметр должен быть 1, 2, 3 или 4"
    exit 1
fi

LOG_FILES=""
if [ -d "nginx_logs" ] && [ -n "$(ls -A nginx_logs/*.log 2>/dev/null)" ]; then
    LOG_FILES="nginx_logs/*.log"
elif [ -d "../04/nginx_logs" ] && [ -n "$(ls -A ../04/nginx_logs/*.log 2>/dev/null)" ]; then
    LOG_FILES="../04/nginx_logs/*.log"
elif [ -d "/var/log/nginx" ] && [ -f "/var/log/nginx/access.log" ]; then
    LOG_FILES="/var/log/nginx/access.log"
else
    echo "Ошибка: не найдены файлы логов nginx"
    echo "Поиск велся в:"
    echo "  - ./nginx_logs/*.log"
    echo "  - ../04/nginx_logs/*.log"
    echo "  - /var/log/nginx/access.log"
    exit 1
fi

echo "========================================="
echo "Анализ логов nginx (режим $MODE)"
echo "========================================="
echo "Файлы логов: $LOG_FILES"
echo ""

SCRIPT_DIR=$(dirname "$0")
source "$SCRIPT_DIR/analyzer.sh"

case $MODE in
    1)
        echo "РЕЖИМ 1: Все записи, отсортированные по коду ответа"
        echo "----------------------------------------"
        analyze_mode1 "$LOG_FILES"
        ;;
    2)
        echo "РЕЖИМ 2: Все уникальные IP"
        echo "----------------------------------------"
        analyze_mode2 "$LOG_FILES"
        ;;
    3)
        echo "РЕЖИМ 3: Все запросы с ошибками (4xx, 5xx)"
        echo "----------------------------------------"
        analyze_mode3 "$LOG_FILES"
        ;;
    4)
        echo "РЕЖИМ 4: Уникальные IP среди ошибочных запросов"
        echo "----------------------------------------"
        analyze_mode4 "$LOG_FILES"
        ;;
esac

echo ""
echo "========================================="
echo "Анализ завершен"
echo "========================================="