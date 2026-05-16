# Path to Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"

# Theme is loaded directly below — leave this empty
ZSH_THEME=""

# Plugins bundled with Oh My Zsh
plugins=(git)

source "$ZSH/oh-my-zsh.sh"

# ── Brew-installed plugins ─────────────────────────────────────────────────────
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# ── Powerlevel10k ──────────────────────────────────────────────────────────────
source "$(brew --prefix)/share/powerlevel10k/powerlevel10k.zsh-theme"
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# ── nvm ───────────────────────────────────────────────────────────────────────
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ── .NET ──────────────────────────────────────────────────────────────────────
export DOTNET_CLI_TELEMETRY_OPTOUT=1

# ── User config ────────────────────────────────────────────────────────────────
# Add aliases and machine-specific config below, or in ~/.zshrc.local
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
