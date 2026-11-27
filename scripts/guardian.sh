#!/bin/bash

source /home/aaditya/aadibot_guardian/config/.robot.env
mkdir -p /home/aaditya/aadibot_guardian/logs

echo "[$ROBOT_ID] Guardian Watching Active..."

while true; do
   TIMESTAMP=$(date '+%Y-%m-%d  %H:%M:%S')
   
   if pgrep -f "$PROCESS_NAME" > /dev/null; then
       CUR_PID=$(pgrep -f "$PROCESS_NAME")
       STATUS="HEALTHY - PID: $CUR_PID"
   else 
      STATUS="CRASH DETECTED! Restarting $PROCESS_NAME..."
      /home/aaditya/aadibot_guardian/scripts/$PROCESS_NAME > /dev/null 2>&1 & 
      sleep 1
      NEW_PID=$(pgrep -f "$PROCESS_NAME")
      STATUS="$STATUS -> RECOVERED - New PID: $NEW_PID"
   fi

   if ping -c 1 -W 1 "$TARGET_IP" > /dev/null 2>&1; then
       NET="ONLINE"
   else
       NET="OFFLINE"
   fi

   echo "[$TIMESTAMP] [$ROBOT_ID] Process:  $STATUS  | Net: $NET" | tee -a "$LOG_FILE"

   sleep 5
done
EOF
