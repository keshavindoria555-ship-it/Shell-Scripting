#!/bin/bash

correct_username="admin"
correct_password="12345"

echo "===== LOGIN SYSTEM ====="

echo "Enter username:"
read username

echo "Enter password:"
read password

if [ "$username" = "$correct_username" ] && [ "$password" = "$correct_password" ]; then
    echo "Login Successful! Welcome, $username."
else
    echo "Invalid username or password!"
fi
