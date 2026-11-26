
#!/bin/bash

# Get system information and save it in a log file

DATE=$(date +%Y-%m-%d)
FILE="sysinfo_$DATE.log"

echo "===== System Information =====" | tee -a "$FILE"

echo "Hostname: $(hostname)" | tee -a "$FILE"

echo "Date and Time: $(date)" | tee -a "$FILE"

echo "Logged-in User: $(whoami)" | tee -a "$FILE"

echo "" | tee -a "$FILE"

echo "===== Disk Usage =====" | tee -a "$FILE"
df -h / | tee -a "$FILE"

echo "" | tee -a "$FILE"

echo "===== Memory Usage =====" | tee -a "$FILE"
free -h | tee -a "$FILE"

echo "" | tee -a "$FILE"

echo "===== Top 5 Memory Processes =====" | tee -a "$FILE"
ps aux --sort=-%mem | head -n 6 | tee -a "$FILE"

echo "==============================" | tee -a "$FILE"

echo "Report saved in $FILE"
