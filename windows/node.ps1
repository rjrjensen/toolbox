# Installs nvm-windows and the latest LTS version of Node.
$ErrorActionPreference = "Stop"

if (Get-Command nvm -ErrorAction SilentlyContinue) {
    Write-Host "nvm already installed, skipping."
} else {
    Write-Host "Installing nvm-windows via Chocolatey..."
    choco install nvm -y
    # Reload PATH so nvm is available in this session
    $env:PATH = [System.Environment]::GetEnvironmentVariable("PATH", "Machine") + ";" +
                [System.Environment]::GetEnvironmentVariable("PATH", "User")
}

Write-Host "Installing Node LTS..."
nvm install lts
nvm use lts
