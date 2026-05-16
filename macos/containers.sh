#!/bin/bash
# Wires up docker-compose plugin and starts Colima.
# colima, docker, docker-compose, and docker-credential-helper are installed via Brewfile.
set -euo pipefail

echo "Setting up docker compose plugin..."
mkdir -p ~/.docker/cli-plugins
ln -sfn "$(brew --prefix)/opt/docker-compose/bin/docker-compose" ~/.docker/cli-plugins/docker-compose

if colima status &>/dev/null; then
  echo "Colima already running, skipping start."
else
  echo "Starting Colima (4 CPU, 8 GB RAM)..."
  colima start --cpu 4 --memory 8
fi

echo "Enabling Colima autostart at login..."
brew services start colima

echo "Container setup complete."
