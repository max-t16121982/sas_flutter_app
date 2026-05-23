# SAS App — one-time setup (run from repo root)
$ErrorActionPreference = "Stop"

Write-Host "=== Backend ===" -ForegroundColor Cyan
Set-Location "$PSScriptRoot\backend"
npm install
npx prisma generate
Write-Host "Run migrations when MySQL is ready:" -ForegroundColor Yellow
Write-Host "  npx prisma migrate dev --name init"

Write-Host "`n=== Flutter ===" -ForegroundColor Cyan
Set-Location "$PSScriptRoot\flutter_app"
if (-not (Test-Path "android")) {
    flutter create . --project-name flutter_app
}
flutter pub get

Write-Host "`nDone. Start backend: cd backend; npm run start:dev" -ForegroundColor Green
Write-Host "Start Flutter: cd flutter_app; flutter run" -ForegroundColor Green
