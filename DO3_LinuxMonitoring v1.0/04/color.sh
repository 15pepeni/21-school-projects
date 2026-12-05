#!/bin/bash

white="\e[97m"
red="\e[91m"
green="\e[92m"
blue="\e[96m"
purple="\e[95m"
black="\e[30m"
ENDCOLOR="\e[0m"

whiteT="\e[107m"
redT="\e[101m"
greenT="\e[42m"
blueT="\e[106m"
purpleT="\e[105m"
blackT="\e[40m"

colorback=${whiteT}
colortext=${black}
colorbackAfter=${whiteT}
colortextAfter=${black}

case "$back" in
    "default") colorback=${whiteT};;
    "1") colorback=${whiteT};;
    "2") colorback=${redT};;
    "3") colorback=${greenT};;
    "4") colorback=${blueT};;
    "5") colorback=${purpleT};;
    "6") colorback=${blackT};;
esac

case "$text" in
    "default") colortext=${purple};;
    "1") colortext=${white};;
    "2") colortext=${red};;
    "3") colortext=${green};;
    "4") colortext=${blue};;
    "5") colortext=${purple};;
    "6") colortext=${black};;
esac

case "$backAfter" in
    "default") colorbackAfter=${whiteT};;
    "1") colorbackAfter=${whiteT};;
    "2") colorbackAfter=${redT};;
    "3") colorbackAfter=${greenT};;
    "4") colorbackAfter=${blueT};;
    "5") colorbackAfter=${purpleT};;
    "6") colorbackAfter=${blackT};;
esac

case "$textAfter" in
    "default") colortextAfter=${purple};;
    "1") colortextAfter=${white};;
    "2") colortextAfter=${red};;
    "3") colortextAfter=${green};;
    "4") colortextAfter=${blue};;
    "5") colortextAfter=${purple};;
    "6") colortextAfter=${black};;
esac

function BackColor() {
    if [ $# = 1 ] && [ "$1" != "default" ]; then
        case "$1" in
            1) echo -e "Column 1 background = 1 (${colorback}white$ENDCOLOR)";;
            2) echo -e "Column 1 background = 2 (${colorback}red$ENDCOLOR)";;
            3) echo -e "Column 1 background = 3 (${colorback}green$ENDCOLOR)";;
            4) echo -e "Column 1 background = 4 (${colorback}blue$ENDCOLOR)";;
            5) echo -e "Column 1 background = 5 (${colorback}purple$ENDCOLOR)";;
            6) echo -e "Column 1 background = 6 (${colorback}black$ENDCOLOR)";;
        esac
    else
        echo -e "Column 1 background = default (${colorback}white$ENDCOLOR)"
    fi
}

function TextColor() {
    if [ $# = 1 ] && [ "$1" != "default" ]; then
        case "$1" in
            1) echo -e "Column 1 font color = 1 (${colortext}white$ENDCOLOR)";;
            2) echo -e "Column 1 font color = 2 (${colortext}red$ENDCOLOR)";;
            3) echo -e "Column 1 font color = 3 (${colortext}green$ENDCOLOR)";;
            4) echo -e "Column 1 font color = 4 (${colortext}blue$ENDCOLOR)";;
            5) echo -e "Column 1 font color = 5 (${colortext}purple$ENDCOLOR)";;
            6) echo -e "Column 1 font color = 6 (${colortext}black$ENDCOLOR)";;
        esac
    else
        echo -e "Column 1 font color = default (${colortext}purple$ENDCOLOR)"
    fi
}

function BackColorAfter() {
    if [ $# = 1 ] && [ "$1" != "default" ]; then
        case "$1" in
            1) echo -e "Column 2 background = 1 (${colorbackAfter}white$ENDCOLOR)";;
            2) echo -e "Column 2 background = 2 (${colorbackAfter}red$ENDCOLOR)";;
            3) echo -e "Column 2 background = 3 (${colorbackAfter}green$ENDCOLOR)";;
            4) echo -e "Column 2 background = 4 (${colorbackAfter}blue$ENDCOLOR)";;
            5) echo -e "Column 2 background = 5 (${colorbackAfter}purple$ENDCOLOR)";;
            6) echo -e "Column 2 background = 6 (${colorbackAfter}black$ENDCOLOR)";;
        esac
    else
        echo -e "Column 2 background = default (${colorbackAfter}white$ENDCOLOR)"
    fi
}

function TextColorAfter() {
    if [ $# = 1 ] && [ "$1" != "default" ]; then
        case "$1" in
            1) echo -e "Column 2 font color = 1 (${colortextAfter}white$ENDCOLOR)";;
            2) echo -e "Column 2 font color = 2 (${colortextAfter}red$ENDCOLOR)";;
            3) echo -e "Column 2 font color = 3 (${colortextAfter}green$ENDCOLOR)";;
            4) echo -e "Column 2 font color = 4 (${colortextAfter}blue$ENDCOLOR)";;
            5) echo -e "Column 2 font color = 5 (${colortextAfter}purple$ENDCOLOR)";;
            6) echo -e "Column 2 font color = 6 (${colortextAfter}black$ENDCOLOR)";;
        esac
    else
        echo -e "Column 2 font color = default (${colortextAfter}purple$ENDCOLOR)"
    fi
}

