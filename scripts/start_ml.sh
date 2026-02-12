#!/bin/bash
set -e

APP_DIR=$1

if [ -z "$APP_DIR" ]; then
  echo "ERROR: App directory not provided"
  exit 1
fi


cd "/home/ubuntu/$APP_DIR"
sudo docker compose up -d

sudo docker run -d \
  --name watchtower \
  --restart always \
  -v /var/run/docker.sock:/var/run/docker.sock \
  containrrr/watchtower

echo "ML service started from $APP_DIR"
