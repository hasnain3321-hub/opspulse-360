#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

URL="http://127.0.0.1:8085"
LOG_FILE="logs/recovery.log"

mkdir -p logs

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" \
    | tee -a "$LOG_FILE"
}

healthy() {
    curl -fsS --max-time 3 "$URL/health" \
    2>/dev/null | grep -qx "OK"
}

log "Starting application health inspection"

if healthy; then
    log "HEALTHY: No recovery required"
    exit 0
fi

sleep 5

if healthy; then
    log "HEALTHY: Temporary failure resolved"
    exit 0
fi

log "INCIDENT: Application is unavailable"

docker compose restart web

log "Recovery action executed"

for attempt in {1..10}; do
    if healthy; then
        log "SUCCESS: Application recovered"
        exit 0
    fi

    sleep 3
done

log "ERROR: Recovery failed"
exit 1
