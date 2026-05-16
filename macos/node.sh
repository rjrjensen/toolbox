#!/bin/bash
# Installs nvm and the latest LTS version of Node.
# nvm recommends against installing via Homebrew, so we use the official script.
# Check https://github.com/nvm-sh/nvm/releases for the latest version tag.
set -euo pipefail

NVM_VERSION="v0.40.1"
NVM_DIR="$HOME/.nvm"

if [ ! -d "$NVM_DIR" ]; then
  echo "Installing nvm $NVM_VERSION..."
  curl -o- "https://raw.githubusercontent.com/nvm-sh/nvm/$NVM_VERSION/install.sh" | bash
else
  echo "nvm already installed, skipping."
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

echo "Installing latest LTS Node..."
nvm install --lts
nvm use --lts
nvm alias default lts/*

echo "Node $(node -v) installed and set as default."
