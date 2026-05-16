#!/bin/bash
# Symlinks dotfiles from this repo into ~.
# Safe to re-run — backs up any existing non-symlink file before replacing it.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

files=(".zshrc" ".zshenv" ".p10k.zsh")

for file in "${files[@]}"; do
  src="$DOTFILES_DIR/$file"
  dest="$HOME/$file"

  if [ -f "$dest" ] && [ ! -L "$dest" ]; then
    echo "Backing up $dest -> $dest.bak"
    mv "$dest" "$dest.bak"
  fi

  ln -sf "$src" "$dest"
  echo "Linked $dest"
done

echo ""
echo "Dotfiles installed."
echo "Next: copy dotfiles/.gitconfig.example to ~/.gitconfig and fill in your name and email."
