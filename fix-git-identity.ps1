# Fix "Author identity unknown" – set Git user for this repo so commit works
# Run once: .\fix-git-identity.ps1

Set-Location $PSScriptRoot
git config user.email "Rahulglitch@users.noreply.github.com"
git config user.name "Rahulglitch"
Write-Host "Git identity set for this repo. You can now run: git add . ; git commit -m '...' ; git push" -ForegroundColor Green
