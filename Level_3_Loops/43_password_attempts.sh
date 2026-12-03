#!/bin/bash
correct_password="linux123"
attempt=1
while (( attempt <= 3 )); do
    read -rsp "Enter password: " entered
    echo
    if [[ "$entered" == "$correct_password" ]]; then
        echo "Access granted."
        exit 0
    fi
    echo "Incorrect password."
    ((attempt++))
done
echo "Access denied. Maximum attempts reached."
exit 1
