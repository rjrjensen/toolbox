# Installs Chocolatey if not already present.
$ErrorActionPreference = "Stop"

if (Get-Command choco -ErrorAction SilentlyContinue) {
    Write-Host "Chocolatey already installed, skipping."
} else {
    Write-Host "Installing Chocolatey..."
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
}

# Install core packages
$packages = @(
    "terraform",
    "awscli"
)

foreach ($pkg in $packages) {
    Write-Host "Installing $pkg..."
    choco install $pkg -y
}
