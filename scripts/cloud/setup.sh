#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/../.."

sudo apt-get update

sudo apt-get install -y \
    ca-certificates curl git cron util-linux

sudo install -m 0755 -d /etc/apt/keyrings

sudo curl -fsSL \
    https://download.docker.com/linux/ubuntu/gpg \
    -o /etc/apt/keyrings/docker.asc

sudo chmod a+r /etc/apt/keyrings/docker.asc

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
| sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update

sudo apt-get install -y \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin

sudo systemctl enable --now docker cron

sudo docker compose \
    -f docker-compose.yml \
    -f docker-compose.cloud.yml \
    up -d --build

bash scripts/health-check.sh

mkdir -p logs

PROJECT_DIR="$PWD"

(sudo crontab -l 2>/dev/null \
    | grep -v '# OPSPULSE-CLOUD-RECOVERY' || true
echo "* * * * * /usr/bin/flock -n \"$PROJECT_DIR/logs/cloud-recovery.lock\" /bin/bash \"$PROJECT_DIR/scripts/auto-recovery.sh\" >> \"$PROJECT_DIR/logs/cloud-cron.log\" 2>&1 # OPSPULSE-CLOUD-RECOVERY") \
| sudo crontab -

echo "SUCCESS: Cloud setup completed"

sudo docker compose ps
