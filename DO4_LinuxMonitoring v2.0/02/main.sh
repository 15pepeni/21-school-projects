#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"

source "$SCRIPT_DIR/checks.sh"
source "$SCRIPT_DIR/functions.sh"

time_start=$(date +"%Y-%m-%d %H:%M:%S")
time_start_seconds=$(date +%s)
path_necessary=$(pwd)/info.log

if ! check_params "$@"; then
    exit 1
fi

trap 'finish_log' EXIT

main_loop "$1" "$2" "$3"