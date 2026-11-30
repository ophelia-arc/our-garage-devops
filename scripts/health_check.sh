#!/bin/bash
LOG_FILE="/home/vboxuser/auto-tuning-app/logs/system_health.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "========================================" >> $LOG_FILE
echo "[$DATE] [INFO] System Diagnostic Started" >> $LOG_FILE

# 1. Sebeke yoxlamasi (DB VM)
if ping -c 1 -W 2 192.168.100.20 > /dev/null 2>&1; then
    echo "[$DATE] [OK] NETWORK: tuning-db (192.168.100.20) elcatandir." >> $LOG_FILE
else
    echo "[$DATE] [ERROR] NETWORK: tuning-db ile elaqe kesilib!" >> $LOG_FILE
fi

# 2. Docker konteynerler yoxlamasi
RUNNING_CONTAINERS=$(docker ps --format "{{.Names}}" | wc -l)
echo "[$DATE] [INFO] DOCKER: Akktiv konteyner sayi: $RUNNING_CONTAINERS" >> $LOG_FILE
docker ps --format "{{.Names}}: ({{.Status}})" >> $LOG_FILE

# 3. Backend API ve Baza yoxlamasi
API_RESP=$(curl -s http://localhost:8000/api/health || echo "FAILED")
echo "[$DATE] [API] Health check cavabi: $API_RESP" >> $LOG_FILE

# 4. OS sistem loglarindan son 3 xeta ya warning
echo "[$DATE] [OS-LOG] /var/log/syslog son qeydler:" >> $LOG_FILE
tail -n 3 /var/log/syslog >> $LOG_FILE 2>&1

echo "[$DATE] [INFO] System Diagnostic Completed" >> $LOG_FILE
tail -n 12 $LOG_FILE
