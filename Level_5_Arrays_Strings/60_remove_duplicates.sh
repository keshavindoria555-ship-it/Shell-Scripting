#!/bin/bash

numbers=(10 20 10 30 20 40 30 50)

unique=()

for ((i=0; i<8; i++))
do
    found=0

    for ((j=0; j<${#unique[@]}; j++))
    do
        if (( numbers[i] == unique[j] ))
        then
            found=1
        fi
    done

    if (( found == 0 ))
    then
        unique+=("${numbers[i]}")
    fi
done

echo "Original: ${numbers[*]}"
echo "Unique: ${unique[*]}"