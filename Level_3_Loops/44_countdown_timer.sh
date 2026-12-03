#!/bin/bash
for ((i=60; i>=0; i--)); do
    echo "$i"
    (( i > 0 )) && sleep 1
done
echo "Time's up!"
