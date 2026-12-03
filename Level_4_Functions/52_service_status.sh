#!/bin/bash
check_service() {
    local service=$1
    if ! command -v systemctl >/dev/null 2>&1; then
        echo "systemctl is not available on this system."
        return 2
    fi
    if systemctl is-active --quiet "$service"; then
        echo "Service '$service' is active."
        return 0
    else
        echo "Service '$service' is not active."
        return 1
    fi
}
read -rp "Enter service name (example: ssh): " service_name
check_service "$service_name"
