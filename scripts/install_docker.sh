#!/bin/bash
set -e


sudo apt update -y


curl -fsSL https://get.docker.com | sudo bash


sudo systemctl enable docker
sudo systemctl start docker


sudo usermod -aG docker ubuntu


sudo mkdir -p /usr/local/lib/docker/cli-plugins
sudo curl -SL https://github.com/docker/compose/releases/download/v2.27.0/docker-compose-linux-x86_64 \
  -o /usr/local/lib/docker/cli-plugins/docker-compose
sudo chmod +x /usr/local/lib/docker/cli-plugins/docker-compose

echo "Docker and Docker Compose installed"
