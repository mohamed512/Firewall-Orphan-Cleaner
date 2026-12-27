# Script to push Firewall Orphan Cleaner changes to GitHub
# Run this on Windows with: powershell -ExecutionPolicy Bypass -File "X:\Firewall-Orphan-Cleaner\PushToGitHub.ps1"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Pushing Firewall Orphan Cleaner v1.1.0" -ForegroundColor Cyan
Write-Host "  to GitHub: mohamed512/Firewall-Orphan-Cleaner" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if gh CLI is installed
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Host "[!] GitHub CLI (gh) not found. Installing..." -ForegroundColor Yellow
    
    # Try to install GitHub CLI using winget
    try {
        & winget install GitHub.cli --silent --accept-source-agreements --accept-package-agreements
        Write-Host "[✓] GitHub CLI installed successfully!" -ForegroundColor Green
    } catch {
        Write-Host "[!] Failed to install GitHub CLI. Please install it manually from: https://github.com/cli/cli#installation" -ForegroundColor Red
        Write-Host ""
        Write-Host "After installation, run this script again." -ForegroundColor Yellow
        exit 1
    }
}

# Authenticate with GitHub
Write-Host "[1/3] Authenticating with GitHub..." -ForegroundColor Cyan
try {
    gh auth login --web
    Write-Host "[✓] Authentication successful!" -ForegroundColor Green
} catch {
    Write-Host "[!] Authentication failed. Please log in manually using: gh auth login" -ForegroundColor Red
    exit 1
}

# Change to project directory
Set-Location "X:\Firewall-Orphan-Cleaner"

# Add all changes
Write-Host "[2/3] Adding changes..." -ForegroundColor Cyan
git add .

# Commit if there are changes
$hasChanges = (git diff --cached --quiet)
if (-not $hasChanges) {
    Write-Host "[!] No changes to commit. Working tree is clean." -ForegroundColor Yellow
} else {
    Write-Host "[✓] Changes added." -ForegroundColor Green
    git commit -m "v1.1.0: High-DPI, RTL, GPO detection, resilience improvements"
    Write-Host "[✓] Commit created!" -ForegroundColor Green
}

# Push to main branch
Write-Host "[3/3] Pushing to GitHub..." -ForegroundColor Cyan
git push origin main -f

# Push the release tag
git push origin v1.1.0

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  SUCCESS! All changes pushed to GitHub." -ForegroundColor Green
Write-Host "  Visit: https://github.com/mohamed512/Firewall-Orphan-Cleaner" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
