#!/bin/bash
source color.sh
source config.conf

INTERFACE=$(ip a | grep -v "lo:" | grep "state UP" | head -1 | awk -F ': ' '{print $2}')
IP=$(ip a show $INTERFACE | grep "inet " | awk '{print $2}' | cut -d '/' -f 1)
CIDR=$(ip a show $INTERFACE | grep "inet " | awk '{print $2}' | cut -d '/' -f 2)
MASK=$(ipcalc -m $CIDR | grep Netmask | awk '{print $2}')

echo -e ${colorback}${colortext}HOSTNAME${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$HOSTNAME${ENDCOLOR}
echo -e ${colorback}${colortext}TIMEZONE${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(timedatectl | grep "Time zone" | awk '{print $3}') $(date +%z)${ENDCOLOR}
echo -e ${colorback}${colortext}USER${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$USER${ENDCOLOR}
echo -e ${colorback}${colortext}OS${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(cat /etc/os-release | grep PRETTY_NAME | cut -d '"' -f 2)${ENDCOLOR}
echo -e ${colorback}${colortext}DATE${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(date +%d) $(date +%b) $(date +%Y) $(date +%T)${ENDCOLOR}
echo -e ${colorback}${colortext}UPTIME${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(uptime -p)${ENDCOLOR}
echo -e ${colorback}${colortext}UPTIME_SEC${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(cat /proc/uptime | awk '{print $1}')${ENDCOLOR}
echo -e ${colorback}${colortext}IP${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$IP${ENDCOLOR}
echo -e ${colorback}${colortext}MASK${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$MASK${ENDCOLOR}
echo -e ${colorback}${colortext}GATEWAY${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(ip r | grep "default" | awk '{print $3}')${ENDCOLOR}
echo -e ${colorback}${colortext}RAM_TOTAL${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(free | grep Mem | awk '{kbyte =$2 /1024/1024; printf("%.3f GB", kbyte)}')${ENDCOLOR}
echo -e ${colorback}${colortext}RAM_USED${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(free | grep Mem | awk '{kbyte =$3 /1024/1024; printf("%.3f GB", kbyte)}')${ENDCOLOR}
echo -e ${colorback}${colortext}RAM_FREE${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(free | grep Mem | awk '{kbyte =$4 /1024/1024; printf("%.3f GB", kbyte)}')${ENDCOLOR}
echo -e ${colorback}${colortext}SPACE_ROOT${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(df / | awk 'NR==2 {printf "%.2f MB", $2/1024}')${ENDCOLOR}
echo -e ${colorback}${colortext}SPACE_ROOT_USED${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(df / | awk 'NR==2 {printf "%.2f MB", $3/1024}')${ENDCOLOR}
echo -e ${colorback}${colortext}SPACE_ROOT_FREE${ENDCOLOR} = ${colorbackAfter}${colortextAfter}$(df / | awk 'NR==2 {printf "%.2f MB", $4/1024}')${ENDCOLOR}

echo ""
BackColor "$column1_background"
TextColor "$column1_font_color"
BackColorAfter "$column2_background"
TextColorAfter "$column2_font_color"