# .NET development helpers

# Delete all bin/ and obj/ folders in the current solution tree
function Invoke-DotnetClean {
    $folders = Get-ChildItem .\ -Include bin, obj -Recurse
    $total = $folders.Count
    if ($total -eq 0) {
        Write-Host "Nothing to clean." -ForegroundColor Green
        return
    }

    for ($i = 0; $i -lt $total; $i++) {
        $pct = [int](($i / $total) * 100)
        Write-Progress -Activity "Cleaning solution" `
                       -Status "Deleting $($folders[$i].FullName)" `
                       -PercentComplete $pct
        Remove-Item $folders[$i].FullName -Force -Recurse
    }

    Write-Progress -Activity "Cleaning solution" -Completed
    Write-Host "Removed $total folders." -ForegroundColor Green
}
Set-Alias clean Invoke-DotnetClean

# Build the solution in the current directory
function Invoke-DotnetBuild {
    param(
        [ValidateSet("Debug", "Release")]
        [string]$Configuration = "Debug"
    )
    dotnet build --configuration $Configuration
}
Set-Alias build Invoke-DotnetBuild

# Run all tests in the solution
function Invoke-DotnetTest {
    param(
        [ValidateSet("Debug", "Release")]
        [string]$Configuration = "Debug",
        [switch]$NoBuild
    )
    $args = @("test", "--configuration", $Configuration)
    if ($NoBuild) { $args += "--no-build" }
    & dotnet @args
}
Set-Alias test Invoke-DotnetTest

# Restore NuGet packages
function Invoke-DotnetRestore {
    dotnet restore
}
Set-Alias restore Invoke-DotnetRestore

# List outdated NuGet packages across the solution
function Get-OutdatedPackages {
    Get-ChildItem -Recurse -Filter "*.csproj" | ForEach-Object {
        Write-Host "`n$($_.Name)" -ForegroundColor Cyan
        dotnet list $_.FullName package --outdated
    }
}
Set-Alias outdated Get-OutdatedPackages
