#!/bin/bash
# Installs Oh My Zsh. powerlevel10k is installed via Brewfile.
set -euo pipefail

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo "Oh My Zsh already installed, skipping."
fi

echo "Shell setup done. dotfiles/install.sh will apply your .zshrc."
