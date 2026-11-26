
#!/bin/bash

# Check if log file is provided
if [ -z "$1" ]; then
    echo "Please provide a log file name"
    exit 1
fi

FILE=$1

# Check if file exists
if [ ! -f "$FILE" ]; then
    echo "File not found!"
    exit 1
fi

# Count total requests
TOTAL=$(wc -l < "$FILE")

# Count 404 errors
ERRORS=$(awk '$9 == 404 {count++} END {print count+0}' "$FILE")

echo "===== Log Report ====="

echo "Total Requests: $TOTAL"

echo "404 Errors: $ERRORS"

echo ""
echo "Top 3 IP Addresses:"

# Find top 3 IP addresses
awk '{print $1}' "$FILE" | sort | uniq -c | sort -rn | head -3

echo "======================"
