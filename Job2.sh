#!/bin/bash
set -e

echo "====== Building Docker Image ======"

# Variables
IMAGE_NAME="php-app"
IMAGE_TAG="v${BUILD_NUMBER}"
LATEST_TAG="latest"

# Build Docker image
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .
docker tag ${IMAGE_NAME}:${IMAGE_TAG} ${IMAGE_NAME}:${LATEST_TAG}

# Verify build
docker images | grep ${IMAGE_NAME}

# Save image info for next job
echo "IMAGE_NAME=${IMAGE_NAME}" > docker-image.env
echo "IMAGE_TAG=${IMAGE_TAG}" >> docker-image.env
echo "BUILD_NUMBER=${BUILD_NUMBER}" >> docker-image.env
