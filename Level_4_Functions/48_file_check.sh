#!/bin/bash
check_file() {
    local file=$1
    if [[ -f "$file" ]]; then
        echo "File exists: $file"
        return 0
    else
        echo "File does not exist: $file"
        return 1
    fi
}
read -rp "Enter file path: " path
check_file "$path"
