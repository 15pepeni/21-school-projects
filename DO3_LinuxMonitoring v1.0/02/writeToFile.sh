#!/bin/bash

FILENAME=$(date "+%d_%m_%y_%H_%M_%S").status

INTERFACE=$(ip a | grep -v "lo:" | grep "state UP" | head -1 | awk -F ': ' '{print $2}')

# Получаем CIDR (число после /)
CIDR=$(ip a show $INTERFACE | grep "inet " | awk '{print $2}' | cut -d '/' -f 2)

# Получаем маску в формате xxx.xxx.xxx.xxx через ipcalc
MASK=$(ipcalc -m $CIDR | grep Netmask | awk '{print $2}')

{
    echo "HOSTNAME = $(hostname)"
    echo "TIMEZONE = $(timedatectl | grep "Time zone" | awk '{print $3}') $(date +%z)"
    echo "USER = $USER"
    echo "OS = $(cat /etc/os-release | grep PRETTY_NAME | cut -d '"' -f 2)"
    echo "DATE = $(date +%d) $(date +%b) $(date +%Y) $(date +%T)"
    echo "UPTIME = $(uptime -p)"
    echo "UPTIME_SEC = $(cat /proc/uptime | awk '{print $1}')"
    echo "IP = $(ip a show $INTERFACE | grep "inet " | awk '{print $2}' | cut -d '/' -f 1)"
    echo "MASK = $MASK"
    echo "GATEWAY = $(ip r | grep "default" | awk '{print $3}')"
    echo "RAM_TOTAL = $(free | grep Mem | awk '{kbyte =$2 /1024/1024; printf("%.3f GB", kbyte)}')"
    echo "RAM_USED = $(free | grep Mem | awk '{kbyte =$3 /1024/1024; printf("%.3f GB", kbyte)}')"
    echo "RAM_FREE = $(free | grep Mem | awk '{kbyte =$4 /1024/1024; printf("%.3f GB", kbyte)}')"
    echo "SPACE_ROOT = $(df / | awk 'NR==2 {printf "%.2f MB", $2/1024}')"
    echo "SPACE_ROOT_USED = $(df / | awk 'NR==2 {printf "%.2f MB", $3/1024}')"
    echo "SPACE_ROOT_FREE = $(df / | awk 'NR==2 {printf "%.2f MB", $4/1024}')"
} > "$FILENAME"

echo "Данные сохранены в файл: $FILENAME"