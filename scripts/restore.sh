#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

ARCHIVE=$(find backups -maxdepth 1 \
    -name 'opspulse-backup-*.tar.gz' \
    | sort | tail -n 1)

if [ -z "$ARCHIVE" ]; then
    echo "ERROR: No backup found"
    exit 1
fi

(
    cd backups
    sha256sum -c "$(basename "$ARCHIVE").sha256"
)

DEST=$(mktemp -d backups/restore-test-XXXXXX)

tar -xzf "$ARCHIVE" -C "$DEST"

diff -r app "$DEST/app"
diff -r monitoring "$DEST/monitoring"
diff docker-compose.yml "$DEST/docker-compose.yml"
diff Jenkinsfile "$DEST/Jenkinsfile"
diff terraform/main.tf "$DEST/terraform/main.tf"

echo "SUCCESS: Restore verification passed"
echo "Restored files: $DEST"
