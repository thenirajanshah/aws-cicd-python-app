#!/bin/bash
set -e
IMAGE="docker.io/YOUR_DOCKERHUB_USERNAME/simple-python-flask-app:latest"
docker pull "$IMAGE"
docker rm -f flask-app 2>/dev/null || true
docker run -d --name flask-app --restart unless-stopped -p 5000:5000 "$IMAGE"