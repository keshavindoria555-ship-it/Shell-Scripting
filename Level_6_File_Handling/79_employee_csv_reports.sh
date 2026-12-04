#!/bin/bash
csv_file="employees.csv"

if [ ! -f "$csv_file" ]; then
    echo "Create employees.csv first!"
    exit 1
fi

mkdir -p employee_reports

while IFS=',' read -r id name department salary
do
    [ "$id" = "ID" ] && continue
    [ -z "$id" ] && continue

    cat > "employee_reports/employee_${id}.txt" <<EOF
Employee ID: $id
Name: $name
Department: $department
Salary: $salary
EOF
done < "$csv_file"

echo "Reports created in employee_reports/"
