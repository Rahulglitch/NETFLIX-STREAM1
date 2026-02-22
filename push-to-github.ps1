# Push Netflix project to https://github.com/Rahulglitch/NETFLIX-STREAM.git
# Run this in PowerShell after installing Git: https://git-scm.com/download/win

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "Checking for Git..." -ForegroundColor Cyan
$git = Get-Command git -ErrorAction SilentlyContinue
if (-not $git) {
    Write-Host "ERROR: Git is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Install from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Then restart PowerShell and run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host "Initializing repo (if needed)..." -ForegroundColor Cyan
if (-not (Test-Path .git)) { git init }

Write-Host "Adding remote..." -ForegroundColor Cyan
if (-not (git remote get-url origin 2>$null)) {
    git remote add origin https://github.com/Rahulglitch/NETFLIX-STREAM.git
} else {
    git remote set-url origin https://github.com/Rahulglitch/NETFLIX-STREAM.git
}

# Fix: "Author identity unknown" – set Git user for this repo (required for commit)
Write-Host "Setting Git identity for this repo..." -ForegroundColor Cyan
git config user.email "Rahulglitch@users.noreply.github.com"
git config user.name "Rahulglitch"

Write-Host "Staging and committing..." -ForegroundColor Cyan
git add .
git commit -m "Initial commit: Netflix-style movie app with React, Vite, Tailwind, OMDb" 2>$null
if ($LASTEXITCODE -ne 0) { Write-Host "(Nothing to commit or already committed - continuing to push)" -ForegroundColor Gray }

Write-Host "Pushing to main..." -ForegroundColor Cyan
git branch -M main
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "Done! Code is at: https://github.com/Rahulglitch/NETFLIX-STREAM" -ForegroundColor Green
} else {
    Write-Host "Push failed. If GitHub asked for login, use your username + Personal Access Token (not password)." -ForegroundColor Yellow
    Write-Host "Create a token: https://github.com/settings/tokens" -ForegroundColor Yellow
    exit 1
}
