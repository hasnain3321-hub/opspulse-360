#!/bin/bash

set -euo pipefail

URL="${1:-http://127.0.0.1:8085}"

echo "===== OPSPULSE | HEALTH CHECK ====="
echo "Date: $(date)"

for attempt in {1..10}
do
    if curl -fsS --max-time 3 "$URL/health" | grep -qx "OK"
    then
        echo "SUCCESS: Application is healthy"
        exit 0
    fi

    echo "Attempt $attempt: Waiting for application"
    sleep 2
done

echo "ERROR: Application is unavailable"
exit 1
