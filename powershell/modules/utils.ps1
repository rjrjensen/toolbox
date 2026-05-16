# General utilities

# Open Windows Explorer in the current directory
function Open-Explorer {
    explorer.exe .
}
Set-Alias explore Open-Explorer

# Show the size of a directory
function Get-DirectorySize {
    param([string]$Path = ".")
    $size = (Get-ChildItem -Path $Path -Recurse -File -ErrorAction SilentlyContinue |
             Measure-Object -Property Length -Sum).Sum
    $mb = [math]::Round($size / 1MB, 2)
    Write-Host "$mb MB" -ForegroundColor Cyan
}
Set-Alias dirsize Get-DirectorySize

# Reload the profile without restarting the shell
function Invoke-ReloadProfile {
    . $PROFILE
    Write-Host "Profile reloaded." -ForegroundColor Green
}
Set-Alias reload Invoke-ReloadProfile
