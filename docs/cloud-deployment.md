# OpsPulse 360 - AWS Deployment on Demand

Status: Cloud-ready configuration.
Live AWS deployment has not yet been tested.

## Requirements

- AWS CLI configured with an authorized profile
- Terraform
- AWS credits or an approved budget
- Default VPC and default subnets in ap-southeast-2
- Ubuntu EC2 instance

## 1. Generate SSH Key

    ssh-keygen -t ed25519 -f ~/.ssh/opspulse-cloud

Do not overwrite an existing key.

## 2. Provision AWS Infrastructure

    cd terraform/aws
    terraform init
    terraform validate

    export TF_VAR_ssh_cidr="$(curl -4fsS https://checkip.amazonaws.com)/32"

    terraform plan -out=cloud.tfplan
    terraform apply cloud.tfplan

Review the plan before applying.

## 3. Connect to EC2

    terraform output -raw public_ip

    ssh -i ~/.ssh/opspulse-cloud ubuntu@PUBLIC_IP

Replace PUBLIC_IP with the actual output.

## 4. Deploy Application

Run these commands on the AWS server:

    git clone https://github.com/hasnain3321-hub/opspulse-360.git
    cd opspulse-360
    bash scripts/cloud/setup.sh

## 5. Public Website

    http://PUBLIC_IP

## 6. Secure Monitoring Access

Run on your local computer:

    ssh -N -i ~/.ssh/opspulse-cloud \
      -L 13000:127.0.0.1:3000 \
      -L 19090:127.0.0.1:9090 \
      -L 19093:127.0.0.1:9093 \
      ubuntu@PUBLIC_IP

Open locally:

- Grafana: http://localhost:13000
- Prometheus: http://localhost:19090
- Alertmanager: http://localhost:19093

## 7. Verify Automatic Recovery

On the EC2 server:

    cd ~/opspulse-360
    sudo docker compose stop web
    sleep 90
    tail -n 20 logs/recovery.log
    bash scripts/health-check.sh

## 8. Destroy After Demonstration

Back up any required cloud data first.

On your local computer:

    cd ~/opspulse-360/terraform/aws
    terraform plan -destroy -out=destroy.tfplan
    terraform apply destroy.tfplan
    terraform state list

Review the destroy plan before applying.

## Cost and Security

- Do not leave unused EC2 instances running.
- Review AWS billing after demonstrations.
- Keep Terraform state and SSH keys private.
- Monitoring ports must not be publicly exposed.
- Public HTTP is for a temporary portfolio demo.
- Configure HTTPS before permanent public hosting.
- Cloud deployment and recovery require live verification.
- Jenkins remote deployment is not configured yet.
