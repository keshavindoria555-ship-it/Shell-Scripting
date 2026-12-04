#!/bin/bash
df -P -h | awk 'NR > 1 {
    usage=$5
    gsub("%", "", usage)
    if (usage > 90) {
        print "ALERT: " $6 " is using " usage "% disk space"
    }
}'
