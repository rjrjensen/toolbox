# GitButler

GitButler is a Git client that lets you work on multiple branches simultaneously
using a virtual branches model — you stack changes into independent lanes and
push them as separate branches without constant stashing or switching.

## Install

The CLI (`but`) is installed via Brewfile:

```
brew "gitbutler"
```

Alternatively, use the official installer script:

```sh
curl -fsSL https://gitbutler.com/cli | sh
```

The desktop app is a separate download from https://gitbutler.com/downloads
and is not currently available as a Homebrew cask.

## Initial setup

In any existing Git repo:

```sh
but setup
```

This configures the repo to work with GitButler. If you run any `but` command
in an uninitialized repo in an interactive terminal, it will offer to run setup
for you automatically.

## Core workflow

```sh
but branch list              # List virtual branches
but branch create <name>     # Create a new virtual branch
but commit                   # Commit changes on the active branch
but push                     # Push the current virtual branch
```

## Docs

- [GitButler Docs](https://docs.gitbutler.com)
- [CLI Overview](https://docs.gitbutler.com/cli-overview)
- [CLI Installation](https://docs.gitbutler.com/cli-guides/installation)
