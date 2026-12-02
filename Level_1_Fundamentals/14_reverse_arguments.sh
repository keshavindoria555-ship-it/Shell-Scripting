#!/bin/bash

echo "Total arguments: $#"

echo "Arguments in original order:"
echo "$@"

echo "Arguments in reverse order:"

for (( i=$#; i>0; i-- ))
do
    echo "${!i}"
done
