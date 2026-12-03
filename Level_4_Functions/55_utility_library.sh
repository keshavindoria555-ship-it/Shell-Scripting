#!/bin/bash
say_hello() { echo "Hello, ${1:-User}!"; }
show_date() { date; }
show_time() { date +"%H:%M:%S"; }
show_directory() { pwd; }
list_files() { ls -lah "${1:-.}"; }
make_directory() { mkdir -p -- "$1"; }
check_file() { [[ -f "$1" ]] && echo "File exists" || echo "File not found"; }
check_directory() { [[ -d "$1" ]] && echo "Directory exists" || echo "Directory not found"; }
disk_usage() { df -h "${1:-.}"; }
memory_usage() { free -h; }
current_user() { whoami; }
count_lines() { wc -l < "$1"; }

say_hello "Keshav Indoria"
show_date
show_time
show_directory
list_files .
current_user
