# Git helpers

# Show a compact, colorized log of recent commits
function Get-GitLog {
    param([int]$Count = 20)
    git log --oneline --graph --decorate -n $Count
}
Set-Alias gl Get-GitLog

# Prune local branches that have been merged and deleted on the remote
function Remove-MergedBranches {
    git fetch --prune
    $merged = git branch --merged main | Where-Object { $_ -notmatch '^\*' -and $_.Trim() -ne 'main' }
    if (-not $merged) {
        Write-Host "No merged branches to remove." -ForegroundColor Green
        return
    }
    $merged | ForEach-Object {
        $branch = $_.Trim()
        Write-Host "Removing $branch"
        git branch -d $branch
    }
}
Set-Alias prune-branches Remove-MergedBranches
