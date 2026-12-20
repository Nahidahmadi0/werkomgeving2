#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="demosite-nginx:local"
CONTAINER_NAME="demosite-container"

docker build -t "$IMAGE_NAME" .

if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  docker rm -f "$CONTAINER_NAME"
fi

docker run -d --name "$CONTAINER_NAME" -p 8888:80 "$IMAGE_NAME"
