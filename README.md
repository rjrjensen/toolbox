# toolbox

Personal developer environment setup for macOS (primary) and Windows.

## Quick start — new Mac

```sh
git clone https://github.com/rjrjensen/toolbox.git ~/toolbox
chmod +x ~/toolbox/macos/bootstrap.sh ~/toolbox/macos/*.sh ~/toolbox/dotfiles/install.sh
~/toolbox/macos/bootstrap.sh
```

Then follow **[docs/new-machine-checklist.md](docs/new-machine-checklist.md)** for the manual steps.

---

## Repo structure

```
toolbox/
├── macos/                  # macOS install scripts
│   ├── bootstrap.sh        # Run this on a new Mac
│   ├── Brewfile            # All Homebrew packages and casks
│   ├── shell.sh            # Oh My Zsh
│   ├── node.sh             # nvm + Node LTS
│   ├── containers.sh       # Colima + docker-compose
│   └── dev.sh              # CDKTF and other npm-based CLIs
│
├── windows/                # Windows install scripts
│   ├── bootstrap.ps1       # Run this on a new Windows machine (elevated)
│   ├── chocolatey.ps1      # Chocolatey + core packages
│   └── node.ps1            # nvm-windows + Node LTS
│
├── dotfiles/               # Shell config, symlinked into ~
│   ├── install.sh          # Creates symlinks
│   ├── .zshrc              # zsh config (Oh My Zsh, p10k, nvm)
│   ├── .zshenv             # Environment variables
│   ├── .p10k.zsh           # Powerlevel10k prompt config
│   └── .gitconfig.example  # Git config template (copy → ~/.gitconfig)
│
├── config/
│   ├── vscode/             # settings.json, keybindings.json, extensions list
│   └── warp/               # Notes on Warp (settings sync via cloud)
│
├── powershell/
│   ├── Microsoft.Powershell_profile.ps1
│   └── modules/            # dotnet.ps1, git.ps1, utils.ps1
│
└── docs/                   # Guides for tools that can't be fully scripted
    ├── iac.md              # Terraform + CDKTF
    ├── remote-dev.md       # Wake-on-LAN
    ├── dictation.md        # TypeWhisper
    ├── gitbutler.md        # GitButler CLI + desktop app
    └── new-machine-checklist.md
```

## What gets installed

### macOS (via Brewfile)

| Category | Tools |
|----------|
| Shell | powerlevel10k, zsh-autosuggestions, zsh-syntax-highlighting |
| Utilities | git, curl, wget, tree, jq, wakeonlan |
| Cloud | awscli, gh, gitbutler, terraform |
| Containers | colima, docker, docker-compose |
| Apps | Warp, VS Code, Rider, IntelliJ IDEA, .NET SDK |

### macOS (via scripts)

| Tool | Script | Why not Brewfile |
|------|--------|------------------|
| Oh My Zsh | `shell.sh` | Official curl installer |
| nvm + Node | `node.sh` | nvm recommends against Homebrew |
| Colima config | `containers.sh` | Needs docker-compose symlink + service setup |
| CDKTF CLI | `dev.sh` | npm global install |

## Secrets

This repo is public. Never commit credentials.

Files with secrets use `.example` equivalents committed here:

| Example file | Real file | Contents |
|---|---|---|
| `dotfiles/.gitconfig.example` | `~/.gitconfig` | name, email |

For AWS keys, GitHub tokens, and anything else sensitive, use `~/.zshrc.local`
(sourced by `.zshrc`, never committed) or your system keychain.
