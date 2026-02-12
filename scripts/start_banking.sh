#!/bin/bash
set -e


cd /home/ubuntu/banking-app
sudo docker compose up -d


cd /home/ubuntu/monitoring
sudo docker compose -f docker-compose.monitoring.yml up -d


sudo docker run -d \
  --name watchtower \
  --restart always \
  -v /var/run/docker.sock:/var/run/docker.sock \
  containrrr/watchtower

echo "Banking + monitoring containers started"
