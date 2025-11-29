#!/usr/bin/env bash
set -euo pipefail

# === Detect whether we need sudo ===
if [ "$(id -u)" -eq 0 ]; then
	SUDO=""
else
	SUDO="sudo"
fi

REPO_URL="https://github.com/tailvar/aie-droplet-setup.git"
PROJECT_NAME="aie-droplet-setup"
IMAGE_NAME="aie-project-gpu"

echo "=== 1. Installing system dependencies==="
$SUDO apt-get update
$SUDO apt-get install -y \
	git \
	docker.io \
	vim \
	curl \
	build-essential

# Enable and start Docker if possible
$SUDO systemctl enable docker || true
$SUDO systemctl start docker || true

ech0 "=== 2. Cloning or updating repo ==="
if [ ! -d "$PROJECT_NAME" ]; then
	git clone "$REPO_URL"
else
	echo "Repo exists - updating..."
	cd "$PROJECT_NAME"
	git pull
	cd ..
fi

cd "$PROJECT_NAME"

echo "=== 3. Building Docker image (${IMAGE_NAME}:latest)==="
docker build -t "${IMAGE_NAME}:latest" .

echo
echo "=== Setup complete ==="
echo "To start a GPU dev container, run:"
echo " cd $PROJECT_NAME"
echo " docker run --gpus all -it --rm -v \$(pwd):/workspace ${IMAGE_NAME}:latest"
echo

