#!/bin/bash

SCRIPT_DIR=$(dirname "$0")
source "$SCRIPT_DIR/generator.sh"

LOG_DIR="$(pwd)/nginx_logs"
mkdir -p "$LOG_DIR"

echo "========================================="
echo "Генератор логов nginx (combined format)"
echo "========================================="
echo "Логи будут сохранены в: $LOG_DIR"
echo ""

for day_offset in 0 1 2 3 4; do
    generate_log_for_day $day_offset "$LOG_DIR"
done

echo ""
echo "========================================="
echo "Генерация завершена!"
echo "Файлы логов:"
ls -la "$LOG_DIR"/*.log
echo "========================================="