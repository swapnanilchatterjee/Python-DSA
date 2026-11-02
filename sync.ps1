param (
    [string]$Message = ""
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "Python-DSA Git Sync Utility" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor DarkGray

# Check Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git is not installed or not in PATH." -ForegroundColor Red
    exit 1
}

# Ensure inside repo
$repoRoot = git rev-parse --show-toplevel 2>$null
if (-not $repoRoot) {
    Write-Host "Not inside a git repository." -ForegroundColor Red
    exit 1
}

# Current branch
$branch = (git branch --show-current).Trim()
if (-not $branch) { $branch = "main" }

# Stage changes
git add -A

# Check for staged changes
git diff --cached --quiet
$hasChanges = ($LASTEXITCODE -ne 0)

if (-not $hasChanges) {
    Write-Host "No changes detected. Working tree clean!" -ForegroundColor Yellow
    exit 0
}

# Determine commit message
if ([string]::IsNullOrWhiteSpace($Message)) {
    $changedFiles = (git diff --cached --name-only) -join ", "
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Message = "Auto-sync ($timestamp): $changedFiles"
}

Write-Host "Committing: $Message" -ForegroundColor Green
git commit -m "$Message"

Write-Host "Pushing to origin/$branch..." -ForegroundColor Cyan
git push origin $branch

if ($LASTEXITCODE -eq 0) {
    Write-Host "Synced successfully with GitHub repository!" -ForegroundColor Green
} else {
    Write-Host "Failed to push changes." -ForegroundColor Red
}
Write-Host "==============================================" -ForegroundColor DarkGray
Write-Host ""
