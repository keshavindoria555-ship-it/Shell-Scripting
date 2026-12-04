#!/bin/bash
read -r total used < <(free -m | awk '/Mem:/ {print $2, $3}')
usage=$((used * 100 / total))

echo "RAM Usage: ${usage}%"
if [ "$usage" -gt 85 ]; then
    echo "ALERT: RAM usage is above 85%!"
else
    echo "RAM usage is normal."
fi
