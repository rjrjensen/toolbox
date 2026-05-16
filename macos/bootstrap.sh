#!/bin/bash
# Full macOS setup. Safe to re-run on an existing machine.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/..") && pwd)"

step() { echo ""; echo "==> $1"; }

step "Checking for Homebrew..."
if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  # Add brew to PATH for Apple Silicon
  if [[ -f /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
fi

step "Installing packages via Brewfile..."
brew bundle --file="$REPO_DIR/macos/Brewfile"

step "Setting up shell (Oh My Zsh + powerlevel10k)..."
"$REPO_DIR/macos/shell.sh"

step "Setting up Node via nvm..."
"$REPO_DIR/macos/node.sh"

step "Setting up containers (Colima)..."
"$REPO_DIR/macos/containers.sh"

step "Installing dev CLIs (CDKTF, etc.)..."
"$REPO_DIR/macos/dev.sh"

step "Symlinking dotfiles..."
"$REPO_DIR/dotfiles/install.sh"

echo ""
echo "✓ Setup complete. Open a new terminal tab to apply shell changes."
echo "  Run 'p10k configure' to set up your prompt style."
echo "  Copy dotfiles/.gitconfig.example to ~/.gitconfig and fill in your details."
