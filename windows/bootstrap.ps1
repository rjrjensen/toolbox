# Full Windows setup. Run from an elevated PowerShell prompt.
# Safe to re-run on an existing machine.
$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent $PSScriptRoot

Write-Host ""
Write-Host "==> Installing Chocolatey..." -ForegroundColor Cyan
& "$RepoDir\windows\chocolatey.ps1"

Write-Host ""
Write-Host "==> Installing Node via nvm-windows..." -ForegroundColor Cyan
& "$RepoDir\windows\node.ps1"

Write-Host ""
Write-Host "Setup complete." -ForegroundColor Green
Write-Host "See docs/new-machine-checklist.md for remaining manual steps."
