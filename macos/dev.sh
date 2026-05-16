#!/bin/bash
# Installs global dev CLIs that require npm rather than Homebrew.
set -euo pipefail

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

if ! command -v npm &>/dev/null; then
  echo "npm not found — run node.sh first."
  exit 1
fi

echo "Installing CDKTF CLI..."
npm install --global cdktf-cli@latest

echo "Dev CLIs installed."
