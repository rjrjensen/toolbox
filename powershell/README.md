# PowerShell

Profile and utility modules for Windows PowerShell / PowerShell 7.

## Structure

```
powershell/
├── Microsoft.Powershell_profile.ps1   # Entry point — auto-loads all modules
└── modules/
    ├── dotnet.ps1                     # .NET build, test, clean helpers
    ├── git.ps1                        # Git shortcuts
    └── utils.ps1                      # General utilities
```

The profile dot-sources every `.ps1` file in `modules/` automatically, so
adding a new module is just dropping a file in that folder.

## Install

### Option A — Symlink (recommended)

Run once from an elevated PowerShell prompt to point your profile at this repo:

```pwsh
New-Item -ItemType SymbolicLink `
  -Path $PROFILE `
  -Target "$HOME\toolbox\powershell\Microsoft.Powershell_profile.ps1" `
  -Force
```

### Option B — Copy

```pwsh
Copy-Item .\powershell\Microsoft.Powershell_profile.ps1 $PROFILE -Force
```

With a copy you'll need to re-copy whenever the file changes.

## Available commands

### .NET (`modules/dotnet.ps1`)

| Command | Description |
|---------|
| `clean` | Delete all `bin/` and `obj/` folders in the solution |
| `build [-Configuration Debug\|Release]` | Build the solution |
| `test [-Configuration Debug\|Release] [-NoBuild]` | Run all tests |
| `restore` | Restore NuGet packages |
| `outdated` | List outdated NuGet packages across all `.csproj` files |

### Git (`modules/git.ps1`)

| Command | Description |
|---------|
| `gl [-Count 20]` | Compact colorized commit log |
| `prune-branches` | Remove local branches merged into main |

### Utils (`modules/utils.ps1`)

| Command | Description |
|---------|
| `explore` | Open Explorer in the current directory |
| `dirsize [path]` | Show the size of a directory in MB |
| `reload` | Reload the profile without restarting the shell |

## Adding a new module

1. Create `powershell/modules/yourmodule.ps1`
2. Define functions and `Set-Alias` entries as needed
3. It will be loaded automatically on the next shell start (or run `reload`)
