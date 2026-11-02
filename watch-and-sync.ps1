<#
.SYNOPSIS
    Real-time file watcher that automatically commits and pushes changes to GitHub.
.DESCRIPTION
    Monitors the Python-Dsa directory for file additions, modifications, and deletions.
    Debounces events by 5 seconds to allow file writes to finish, then runs git commit and git push.
#>

$folder = $PSScriptRoot
$debounceSeconds = 5

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " Python-DSA Real-Time Auto-Sync Watcher Started" -ForegroundColor Green
Write-Host " Watching: $folder" -ForegroundColor Yellow
Write-Host " Press [Ctrl+C] to stop watching." -ForegroundColor DarkGray
Write-Host "==========================================================" -ForegroundColor Cyan

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $folder
$watcher.IncludeSubdirectories = $true
$watcher.EnableRaisingEvents = $true
$watcher.NotifyFilter = [System.IO.NotifyFilters]'FileName, LastWrite'

$pendingChanges = [System.Collections.Generic.HashSet[string]]::new()
$lockObj = [System.Object]::new()
$lastChangeTime = [System.DateTime]::MinValue

$action = {
    param($source, $eventArgs)
    $name = $eventArgs.Name
    # Ignore git directory, virtual environments, cache, and sync scripts themselves
    if ($name -match '(\.git[\\/]|\.vscode[\\/]|\.venv[\\/]|__pycache__[\\/]|\.log$|\.tmp$)') {
        return
    }

    [System.Threading.Monitor]::Enter($lockObj)
    try {
        [void]$pendingChanges.Add($name)
        $script:lastChangeTime = [System.DateTime]::Now
    }
    finally {
        [System.Threading.Monitor]::Exit($lockObj)
    }
}

$createdEvent = Register-ObjectEvent $watcher 'Created' -Action $action
$changedEvent = Register-ObjectEvent $watcher 'Changed' -Action $action
$deletedEvent = Register-ObjectEvent $watcher 'Deleted' -Action $action
$renamedEvent = Register-ObjectEvent $watcher 'Renamed' -Action $action

try {
    while ($true) {
        Start-Sleep -Seconds 1
        $shouldSync = $false
        $filesList = @()

        [System.Threading.Monitor]::Enter($lockObj)
        try {
            if ($pendingChanges.Count -gt 0 -and ([System.DateTime]::Now - $lastChangeTime).TotalSeconds -ge $debounceSeconds) {
                $shouldSync = $true
                $filesList = [string[]]($pendingChanges)
                $pendingChanges.Clear()
            }
        }
        finally {
            [System.Threading.Monitor]::Exit($lockObj)
        }

        if ($shouldSync) {
            $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
            $summary = ($filesList | Select-Object -First 3) -join ", "
            if ($filesList.Count -gt 3) { $summary += " and $( $filesList.Count - 3 ) more" }
            $commitMsg = "Auto-sync ($timestamp): $summary"

            Write-Host ""
            Write-Host "Detected change in: $summary" -ForegroundColor Cyan
            Write-Host "Staging and committing..." -ForegroundColor DarkGray
            
            git add -A
            git diff --cached --quiet
            if ($LASTEXITCODE -ne 0) {
                git commit -m "$commitMsg"
                $branch = (git branch --show-current).Trim()
                if (-not $branch) { $branch = "main" }
                Write-Host "Pushing changes to origin/$branch..." -ForegroundColor Yellow
                git push origin $branch
                if ($LASTEXITCODE -eq 0) {
                    Write-Host "Synced successfully at $timestamp!" -ForegroundColor Green
                } else {
                    Write-Host "Push failed. Check connection." -ForegroundColor Red
                }
            } else {
                Write-Host "No net changes to commit." -ForegroundColor DarkGray
            }
        }
    }
}
finally {
    Unregister-Event $createdEvent.Id -ErrorAction SilentlyContinue
    Unregister-Event $changedEvent.Id -ErrorAction SilentlyContinue
    Unregister-Event $deletedEvent.Id -ErrorAction SilentlyContinue
    Unregister-Event $renamedEvent.Id -ErrorAction SilentlyContinue
    $watcher.Dispose()
    Write-Host ""
    Write-Host "Auto-sync watcher stopped." -ForegroundColor Red
}
