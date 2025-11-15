#!/bin/bash

WEB_IP=$(terraform output -raw web_server_ip)
MONITOR_IP=$(terraform output -raw monitoring_server_ip)

cat > ../ansible/inventory.ini <<EOL
[web]
$WEB_IP ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/devops-key

[monitoring]
$MONITOR_IP ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/devops-key
EOL

echo "Updated inventory.ini created with Web + Monitoring server IPs."
