#!/bin/bash
for i in {1..10}
do
    echo "This is file number $i" > "file$i.txt"
done

echo "10 text files created successfully!"
