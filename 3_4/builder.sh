#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: builder <github-repo> <docker-image>"
    exit 1
fi

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"

TEMP_DIR=$(mktemp -d)
trap 'rm -rf "$TEMP_DIR"' 0

echo "Cloning GitHub repository..."
git clone "https://github.com/${GITHUB_REPO}.git" "$TEMP_DIR/repo"

echo "Building Docker image..."
docker build -t "$DOCKER_IMAGE" "$TEMP_DIR/repo"

echo "Logging into Docker Hub..."
printf '%s\n' "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

echo "Pushing Docker image..."
docker push "$DOCKER_IMAGE"

echo "Successfully built and pushed Docker image!"
