# PowerShell Profile
# Loads all modules from the modules/ folder next to this file.

$ModulesPath = Join-Path $PSScriptRoot "modules"
if (Test-Path $ModulesPath) {
    Get-ChildItem -Path $ModulesPath -Filter "*.ps1" | ForEach-Object {
        . $_.FullName
    }
}
