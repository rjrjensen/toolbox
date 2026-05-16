# macOS Setup

Run the bootstrap script to set up a new Mac from scratch:

```sh
git clone https://github.com/rjrjensen/toolbox.git ~/toolbox
cd ~/toolbox
chmod +x macos/bootstrap.sh macos/*.sh dotfiles/install.sh
macos/bootstrap.sh
```

## What it does (in order)

| Step | Script | Notes |
|------|--------|-------|
| 1 | Homebrew | Installed if missing |
| 2 | `Brewfile` | All packages, casks, and taps via `brew bundle` |
| 3 | `shell.sh` | Oh My Zsh |
| 4 | `node.sh` | nvm + latest LTS Node |
| 5 | `containers.sh` | Colima + docker-compose plugin |
| 6 | `dev.sh` | CDKTF CLI (requires Node) |
| 7 | `dotfiles/install.sh` | Symlinks dotfiles into `~` |

## After running bootstrap

1. Open a new terminal tab (shell changes don't apply to the current session)
2. Run `p10k configure` to set up your prompt style
3. Copy `dotfiles/.gitconfig.example` to `~/.gitconfig` and fill in your name and email
4. See `docs/new-machine-checklist.md` for manual steps (JetBrains, Warp, AWS credentials, etc.)

## Maintaining the Brewfile

- Add a new tool: add a line to `Brewfile`, then run `brew bundle`
- Remove a tool: delete the line, then run `brew bundle cleanup`
- Audit what's installed vs what's in the file: `brew bundle check`
