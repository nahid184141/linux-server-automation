
#!/bin/bash

LOG_FILE="logs/monitor.log"

DATE=$(date "+%Y-%m-%d %H:%M:%S")

echo "===== SERVER MONITORING: $DATE =====" | tee -a "$LOG_FILE"

# CPU load
echo "CPU Load:" | tee -a "$LOG_FILE"
uptime | tee -a "$LOG_FILE"

# Memory usage
echo "Memory Usage:" | tee -a "$LOG_FILE"
free -h | tee -a "$LOG_FILE"

# Disk usage
echo "Disk Usage:" | tee -a "$LOG_FILE"
df -h / | tee -a "$LOG_FILE"

# Running processes
echo "Top 5 Processes:" | tee -a "$LOG_FILE"
ps aux --sort=-%cpu | head -6 | tee -a "$LOG_FILE"

echo "================================" | tee -a "$LOG_FILE"
