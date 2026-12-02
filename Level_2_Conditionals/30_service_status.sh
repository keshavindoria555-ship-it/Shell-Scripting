#!/bin/bash

echo "Enter service name (e.g., ssh, cron):"
read service

if systemctl is-active --quiet "$service"; then
    echo "$service service is RUNNING."
else
    echo "$service service is NOT RUNNING."
fi

if systemctl is-enabled --quiet "$service"; then
    echo "$service service is ENABLED at startup."
else
    echo "$service service is NOT ENABLED at startup."
fi
