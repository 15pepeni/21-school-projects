#!/bin/bash

TARGET_DIR="$1"

format_size() {
    local size=$1
    if [ $size -ge 1073741824 ]; then
        printf "%.2f GB" $(echo "scale=2; $size/1073741824" | bc)
    elif [ $size -ge 1048576 ]; then
        printf "%.2f MB" $(echo "scale=2; $size/1048576" | bc)
    elif [ $size -ge 1024 ]; then
        printf "%.2f KB" $(echo "scale=2; $size/1024" | bc)
    else
        printf "%d B" $size
    fi
}

echo "Total number of folders (including all nested ones) = $(find "$TARGET_DIR" -type d 2>/dev/null | wc -l)"

echo "TOP 5 folders of maximum size arranged in descending order (path and size):"
du -b "$TARGET_DIR" 2>/dev/null | sort -nr | head -5 | awk 'BEGIN{i=1}{size=$1; path=$2; if(size>=1073741824) s=sprintf("%.2f GB", size/1073741824); else if(size>=1048576) s=sprintf("%.2f MB", size/1048576); else if(size>=1024) s=sprintf("%.2f KB", size/1024); else s=sprintf("%d B", size); printf "%d - %s, %s\n", i, path, s; i++}'

echo "Total number of files = $(find "$TARGET_DIR" -type f 2>/dev/null | wc -l)"

echo "Number of:"
echo "Configuration files (with the .conf extension) = $(find "$TARGET_DIR" -type f -name "*.conf" 2>/dev/null | wc -l)"
echo "Text files = $(find "$TARGET_DIR" -type f -name "*.txt" 2>/dev/null | wc -l)"
echo "Executable files = $(find "$TARGET_DIR" -type f -executable 2>/dev/null | wc -l)"
echo "Log files (with the extension .log) = $(find "$TARGET_DIR" -type f -name "*.log" 2>/dev/null | wc -l)"
echo "Archive files = $(find "$TARGET_DIR" -type f \( -name "*.zip" -o -name "*.7z" -o -name "*.rar" -o -name "*.tar" -o -name "*.gz" -o -name "*.bz2" \) 2>/dev/null | wc -l)"
echo "Symbolic links = $(find "$TARGET_DIR" -type l 2>/dev/null | wc -l)"

echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
mapfile -t top_files < <(find "$TARGET_DIR" -type f -exec du -b {} + 2>/dev/null | sort -nr | head -10)
count=1
for entry in "${top_files[@]}"; do
    size=$(echo "$entry" | awk '{print $1}')
    path=$(echo "$entry" | awk '{print $2}')
    formatted_size=$(format_size $size)
    file_type=$(file -b "$path" | cut -d' ' -f1)
    echo "$count - $path, $formatted_size, $file_type"
    count=$((count + 1))
done

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
mapfile -t top_exec < <(find "$TARGET_DIR" -type f -executable -exec du -b {} + 2>/dev/null | sort -nr | head -10)
count=1
for entry in "${top_exec[@]}"; do
    size=$(echo "$entry" | awk '{print $1}')
    path=$(echo "$entry" | awk '{print $2}')
    formatted_size=$(format_size $size)
    md5_hash=$(md5sum "$path" | awk '{print $1}')
    echo "$count - $path, $formatted_size, $md5_hash"
    count=$((count + 1))
done

