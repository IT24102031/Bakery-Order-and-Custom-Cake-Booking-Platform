# Bakery App Restart Script
# Run this in PowerShell whenever you want to restart the app

Write-Host "Stopping any running Java processes..." -ForegroundColor Yellow
taskkill /F /IM java.exe 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "Old Java processes stopped." -ForegroundColor Green
} else {
    Write-Host "No existing Java processes found." -ForegroundColor Cyan
}

Start-Sleep -Seconds 1

Write-Host "Starting Bakery App on http://localhost:8080 ..." -ForegroundColor Yellow
.\mvnw.cmd spring-boot:run
