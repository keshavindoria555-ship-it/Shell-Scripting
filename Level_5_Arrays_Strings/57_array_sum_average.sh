#!/bin/bash
numbers=(10 20 30 40 50)
sum=0
for n in "${numbers[@]}"; do
    sum=$((sum + n))
done
count=${#numbers[@]}
average=$(awk -v s="$sum" -v c="$count" 'BEGIN { printf "%.2f", s/c }')
echo "Numbers: ${numbers[*]}"
echo "Total = $sum"
echo "Average = $average"
