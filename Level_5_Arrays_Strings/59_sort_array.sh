#!/bin/bash

numbers=(45 12 89 3 67 24)

echo "Original numbers: ${numbers[*]}"

for ((i=0; i<6; i++))
do
    for ((j=0; j<5-i; j++))
    do
        if (( numbers[j] > numbers[j+1] ))
        then
            temp=${numbers[j]}
            numbers[j]=${numbers[j+1]}
            numbers[j+1]=$temp
        fi
    done
done

echo "Sorted numbers: ${numbers[*]}"