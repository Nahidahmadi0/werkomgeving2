#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="demosite-container"

if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  docker stop "$CONTAINER_NAME"
  docker rm "$CONTAINER_NAME"
fi
