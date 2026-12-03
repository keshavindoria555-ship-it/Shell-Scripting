#!/bin/bash
create_linux_user() {
    local username=$1
    if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*[$]?$ ]]; then
        echo "Invalid username."
        return 1
    fi
    if id "$username" >/dev/null 2>&1; then
        echo "User '$username' already exists."
        return 1
    fi
    if (( EUID != 0 )); then
        echo "Run this script with sudo in a disposable/test Linux VM."
        return 1
    fi
    useradd -m "$username" && echo "User '$username' created."
}
read -rp "Enter username to create: " username
create_linux_user "$username"
