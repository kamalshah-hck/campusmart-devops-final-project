#!/bin/bash
# CampusMart EC2 user data — paste at instance launch (Amazon Linux 2023 or Ubuntu 22.04+)
# Runs once at first boot as root. Logs: /var/log/cloud-init-output.log
set -eux

if command -v dnf >/dev/null 2>&1; then
  dnf update -y
  dnf install -y docker git
  systemctl enable --now docker
  mkdir -p /usr/local/lib/docker/cli-plugins
  curl -SL https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64 -o /usr/local/lib/docker/cli-plugins/docker-compose
  chmod +x /usr/local/lib/docker/cli-plugins/docker-compose
else
  apt-get update -y
  apt-get install -y docker.io docker-compose-v2 git || apt-get install -y docker.io git
  systemctl enable --now docker
fi

git clone https://github.com/kamalshah-hck/campusmart-devops-final-project.git /opt/campusmart
cd /opt/campusmart
docker compose up -d --build
docker compose ps
