#!/bin/bash
declare -A employee1=([name]="Aman" [department]="IT" [salary]="45000")
declare -A employee2=([name]="Priya" [department]="HR" [salary]="42000")
declare -A employee3=([name]="Rahul" [department]="Finance" [salary]="50000")

declare -A employees=([E101]="employee1" [E102]="employee2" [E103]="employee3")

read -rp "Enter employee ID (E101/E102/E103): " id
record=${employees[$id]}
if [[ -z "$record" ]]; then
    echo "Employee ID not found."
    exit 1
fi

declare -n selected="$record"
echo "Employee ID: $id"
echo "Name: ${selected[name]}"
echo "Department: ${selected[department]}"
echo "Salary: ${selected[salary]}"
