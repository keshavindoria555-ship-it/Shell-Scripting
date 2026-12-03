#!/bin/bash
check_memory_usage() {
    if command -v free >/dev/null 2>&1; then
        free -h
    else
        echo "'free' command not found. This script expects Linux."
        return 1
    fi
}
check_memory_usage
