# OpsPulse 360

## DevOps Monitoring, CI/CD and Self-Healing Platform

OpsPulse 360 is a local DevOps project that integrates
automated testing, containerized deployment, infrastructure
monitoring, incident detection, scheduled recovery,
Infrastructure as Code and backup verification.

## Technology Stack

- Linux / Ubuntu WSL2
- Bash Scripting
- Git and GitHub
- Docker and Docker Compose
- Nginx
- Jenkins
- GitHub Actions
- Terraform
- Prometheus
- Grafana
- Node Exporter
- Blackbox Exporter
- Alertmanager
- Cron

## Key Features

- Containerized web application
- Seven automated application checks
- GitHub Actions continuous integration
- Jenkins build and deployment pipeline
- Real-time infrastructure monitoring
- CPU, RAM and disk monitoring
- Application availability monitoring
- HTTP response time monitoring
- Critical application failure alerts
- Scheduled automatic container recovery
- Timestamped incident recovery logs
- Isolated Terraform infrastructure
- SHA256 backup integrity verification
- Non-destructive restore testing

## Getting Started

docker compose up -d --build

## Local Services

| Service | URL |
|---------|-----|
| Application | http://localhost:8085 |
| Grafana | http://localhost:3000 |
| Prometheus | http://localhost:9090 |
| Alertmanager | http://localhost:9093 |
| Jenkins | http://localhost:8080 |

## Testing

Run automated checks:

    bash scripts/test.sh

Verify application health:

    bash scripts/health-check.sh

## Incident Recovery

The recovery script checks application availability,
restarts the web container when required and verifies
application health.

    bash scripts/auto-recovery.sh

Cron executes the recovery script every minute in the
tested local environment.

## Terraform Infrastructure

Terraform provisions an isolated Docker network and
test container without managing the main Compose stack.

    cd terraform
    terraform init
    terraform validate
    terraform plan
    terraform apply

The test application uses localhost:8086.

Review the destroy plan before removing test resources.

## Backup and Restore

    bash scripts/backup.sh
    bash scripts/restore.sh

Backups contain application source code and configuration
files. Restore verification uses a separate test directory.

## Verified Results

- Automated tests: 7/7 passed
- Docker services: 6/6 running
- Jenkins pipeline: 6/6 stages passed
- GitHub Actions CI: successful
- Terraform: 2 resources created and destroyed
- Prometheus critical alert: verified
- Alertmanager alert reception: verified
- Scheduled recovery script duration: 10 seconds
- Recovery after script detection: 5 seconds
- Backup checksum: verified
- Restore comparison: passed

## Limitations

This is a local learning and portfolio project.

Jenkins deployment was manually triggered.
Recovery is scheduled independently using Cron.
The recovery time excludes waiting for the next Cron run.
Alertmanager uses a local receiver.
Recovery requires WSL, Docker and Cron to remain active.
Disable the recovery schedule during planned maintenance.
Backups do not include Docker volume data or historical
monitoring metrics.

## Author

Syed Muhammad Hasnain Abbas Naqvi
Aspiring DevOps Engineer

GitHub: https://github.com/hasnain3321-hub
