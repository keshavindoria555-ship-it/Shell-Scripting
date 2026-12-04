#!/bin/bash
cpu=$(top -bn1 | awk -F'[, ]+' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i=="id") {print 100-$(i-1); exit}}')

if [ -z "$cpu" ]; then
    echo "Could not read CPU usage."
    exit 1
fi

echo "CPU Usage: ${cpu}%"
awk -v usage="$cpu" 'BEGIN {if (usage > 80) print "ALERT: CPU usage is above 80%"; else print "CPU usage is normal"}'
