#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

mkdir -p backups

STAMP=$(date +%Y%m%d-%H%M%S)
ARCHIVE="opspulse-backup-$STAMP.tar.gz"

tar -czf "backups/$ARCHIVE" \
    app \
    nginx \
    monitoring \
    scripts \
    terraform/main.tf \
    terraform/.terraform.lock.hcl \
    .github \
    .gitignore \
    .dockerignore \
    Dockerfile \
    docker-compose.yml \
    Jenkinsfile \
    README.md

cd backups

sha256sum "$ARCHIVE" > "$ARCHIVE.sha256"

sha256sum -c "$ARCHIVE.sha256"

echo "SUCCESS: Backup created and verified"

ls -lh "$ARCHIVE" "$ARCHIVE.sha256"
