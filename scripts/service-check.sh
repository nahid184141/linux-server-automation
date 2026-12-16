#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_FILE="$PROJECT_DIR/logs/service-check.log"

DATE=$(date "+%Y-%m-%d %H:%M:%S")
SERVICES=("ssh" "cron" "nginx")

{
   echo "============================="
   echo "SERVICE MONITORING REPORT"
   echo "Date: $DATE"
   echo "=============================="

   for SERVICE in "${SERVICES[@]}"
   do
      if systemctl is-active --quiet "$SERVICE"; then
         echo "[ok] $SERVICE is running"
      else
         echo "[WARNING] $SERVICE IS NOT RUNNING"
      fi
   done

echo "=============================="
} | tee -a "$LOG_FILE"
