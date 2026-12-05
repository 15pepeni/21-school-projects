#!/bin/bash

    echo HOSTNAME = $HOSTNAME
    echo TIMEZONE = $(timedatectl | grep "Time zone" | awk '{print $3}') $(date +%z)
    echo USER = $USER
    echo OS = $(cat /etc/os-release | grep "PRETTY_NAME" | cut -d '"' -f 2)
    echo DATE = $(date +%d) $(date +%b) $(date +%Y) $(date +%T)
    echo UPTIME = $(uptime -p)
    echo UPTIME_SEC = $(cat /proc/uptime | awk '{print $1}')
    echo IP = $(ip address | grep "inet " | grep -v "127.0.0.1" | awk '{print $2}' | cut -d '/' -f 1 | head -1)
    echo MASK = $(ifconfig | grep "inet " | grep -v "127.0.0.1" | head -1 | awk '{print $4}')
    echo GATEWAY = $(ip r | grep "default" | awk '{print $3}')
echo RAM_TOTAL = $(free | grep Mem | awk '{kbyte =$2 /1024/1024; printf("%.3f GB", kbyte)}')
echo RAM_USED = $(free | grep Mem | awk '{kbyte =$3 /1024/1024; printf("%.3f GB", kbyte)}')
echo RAM_FREE = $(free | grep Mem | awk '{kbyte =$4 /1024/1024; printf("%.3f GB", kbyte)}')
echo SPACE_ROOT = $(df / | awk 'NR==2 {printf "%.2f MB", $2/1024}')
echo SPACE_ROOT_USED = $(df / | awk 'NR==2 {printf "%.2f MB", $3/1024}')
echo SPACE_ROOT_FREE = $(df / | awk 'NR==2 {printf "%.2f MB", $4/1024}')
