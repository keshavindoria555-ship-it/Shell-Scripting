#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Error: No arguments provided!"
    echo "Usage: bash 15_check_arguments.sh <name> <age> <city>"
    exit 1
fi

if [ $# -lt 3 ]; then
    echo "Error: Please provide at least 3 arguments."
    exit 1
fi

echo "Total arguments: $#"
echo "Name: $1"
echo "Age: $2"
echo "City: $3"

echo "All arguments: $@"
echo "Arguments provided successfully!"
