#!/bin/bash

echo "Enter temperature in Celsius:"
read celsius

fahrenheit=$(( (celsius * 9 / 5) + 32 ))

echo "Temperature in Celsius: $celsius°C"
echo "Temperature in Fahrenheit: $fahrenheit°F"
