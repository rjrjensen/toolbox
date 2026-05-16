# Windows Setup

Run the bootstrap script from an elevated PowerShell prompt:

```pwsh
Set-ExecutionPolicy Bypass -Scope Process -Force
cd ~\toolbox
.\windows\bootstrap.ps1
```

## What it does (in order)

| Step | Script | Notes |
|------|--------|-------|
| 1 | `chocolatey.ps1` | Installs Chocolatey if missing |
| 2 | `node.ps1` | nvm-windows + Node LTS |

## After running bootstrap

- See `docs/new-machine-checklist.md` for manual steps
- The PowerShell profile at `powershell/Microsoft.Powershell_profile.ps1` must be copied or symlinked manually — see `powershell/README.md`
