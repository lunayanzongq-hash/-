# LearningCell Project Auto Setup and Run Script
# This script installs dependencies and starts the development server

Write-Host "================================" -ForegroundColor Cyan
Write-Host "LearningCell Project Setup" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

# Change to app directory
$appPath = "$PSScriptRoot\app"
Set-Location $appPath
Write-Host "Working directory: $(Get-Location)" -ForegroundColor Green

# Check if node_modules exists, if not install dependencies
if (-not (Test-Path "node_modules")) {
    Write-Host "`nInstalling dependencies..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Failed to install dependencies" -ForegroundColor Red
        exit 1
    }
    Write-Host "Dependencies installed successfully" -ForegroundColor Green
} else {
    Write-Host "`nnode_modules found. Skipping npm install" -ForegroundColor Green
}

# Start development server
Write-Host "`nStarting development server..." -ForegroundColor Yellow
Write-Host "The app will be available at http://localhost:5173" -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Cyan
Write-Host "`n" -ForegroundColor Cyan

npm run dev
