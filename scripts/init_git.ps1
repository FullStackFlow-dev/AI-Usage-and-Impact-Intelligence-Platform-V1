$ErrorActionPreference = "Stop"
if (-not (Test-Path ".git")) {
    git init
}
git branch -M main
git add .
git status
Write-Host "Review staged files before committing. Ensure .env and raw data are not staged." -ForegroundColor Yellow
