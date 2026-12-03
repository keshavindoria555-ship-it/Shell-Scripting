#!/bin/bash
numbers=(45 12 89 3 67 24)
largest=${numbers[0]}
smallest=${numbers[0]}
for n in "${numbers[@]}"; do
    (( n > largest )) && largest=$n
    (( n < smallest )) && smallest=$n
done
echo "Array: ${numbers[*]}"
echo "Largest = $largest"
echo "Smallest = $smallest"
