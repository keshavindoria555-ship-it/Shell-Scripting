#!/bin/bash
echo "Enter website URL (example: https://example.com):"
read -r url

if curl -L --silent --show-error --fail --max-time 10 "$url" -o /dev/null; then
    echo "Website is reachable!"
else
    echo "Website is not reachable!"
fi
