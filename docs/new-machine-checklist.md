# New Machine Checklist

Steps that can't be automated by `macos/bootstrap.sh`.

## Run first

- [ ] Clone this repo: `git clone https://github.com/rjrjensen/toolbox.git ~/toolbox`
- [ ] Run `chmod +x ~/toolbox/macos/bootstrap.sh ~/toolbox/macos/*.sh ~/toolbox/dotfiles/install.sh`
- [ ] Run `~/toolbox/macos/bootstrap.sh`

## Shell

- [ ] Open a new terminal tab
- [ ] Run `p10k configure` to set up your prompt style
- [ ] Copy `dotfiles/.gitconfig.example` to `~/.gitconfig` and fill in name/email

## AWS

- [ ] Run `aws configure` and enter your Access Key ID, Secret Access Key, and default region
- [ ] Verify with `aws sts get-caller-identity`

## GitHub CLI

- [ ] Run `gh auth login` and follow the prompts

## GitButler

- [ ] Download the desktop app from https://gitbutler.com/downloads
- [ ] Sign in and connect to your GitHub account

## VS Code

- [ ] Copy `config/vscode/settings.json` to `~/Library/Application Support/Code/User/settings.json`
- [ ] Copy `config/vscode/keybindings.json` to `~/Library/Application Support/Code/User/keybindings.json`
- [ ] Install extensions: `cat ~/toolbox/config/vscode/extensions.txt | grep -v '^#' | grep -v '^$' | xargs -L1 code --install-extension`

## JetBrains (Rider / IntelliJ)

- [ ] Sign in to your JetBrains account — settings sync via the cloud
- [ ] Import any exported settings file stored in `config/jetbrains/` (once added)

## Warp

- [ ] Sign in to your Warp account — settings restore from the cloud

## TypeWhisper

- [ ] Download from https://www.typewhisper.com/en/
- [ ] Grant microphone and accessibility permissions
- [ ] Download a Whisper model and configure your hotkey

## macOS System Preferences

- [ ] Enable FileVault (disk encryption)
- [ ] Configure Dock and Mission Control to your preference
- [ ] Set up Touch ID if available
