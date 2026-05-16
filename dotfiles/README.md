# Dotfiles

Shell and git configuration. These are symlinked into `~` by `install.sh` so
edits to `~/.<file>` are reflected directly in this repo.

## Files

| File | Purpose |
|------|---------|
| `.zshrc` | Interactive shell config — plugins, theme, nvm, aliases |
| `.zshenv` | Environment variables loaded for every shell |
| `.p10k.zsh` | Powerlevel10k prompt config (generate with `p10k configure`) |
| `.gitconfig.example` | Git config template — copy to `~/.gitconfig` and fill in |

## Install

```sh
dotfiles/install.sh
```

Or run it via `macos/bootstrap.sh`, which calls it automatically.

## Machine-specific config

Anything you don't want committed (API keys, machine-specific paths, work
aliases) goes in `~/.zshrc.local`. That file is sourced at the bottom of
`.zshrc` but is never tracked by git.

## Updating your p10k config

After running `p10k configure`, save it back to the repo:

```sh
cp ~/.p10k.zsh ~/toolbox/dotfiles/.p10k.zsh
```
