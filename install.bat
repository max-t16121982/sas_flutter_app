@echo off
setlocal
cd /d "%~dp0"

echo.
echo [1/3] Installing backend dependencies...
cd backend
call npm install
if errorlevel 1 (
  echo ERROR: npm install failed. Check Node.js is installed and you have disk space.
  exit /b 1
)

echo.
echo [2/3] Generating Prisma client...
call npx prisma generate
if errorlevel 1 (
  echo WARNING: prisma generate failed. Fix .env / schema if needed.
)

echo.
echo [3/3] Flutter setup...
cd ..\flutter_app
where flutter >nul 2>&1
if errorlevel 1 (
  echo SKIP: Flutter SDK not found on PATH.
  goto done
)
if not exist android (
  echo Creating Flutter platform folders...
  call flutter create . --project-name flutter_app
)
call flutter pub get
if errorlevel 1 (
  echo WARNING: flutter pub get failed.
)

:done
cd ..
echo.
echo Setup complete.
echo   Backend:  cd backend ^& npm run start:dev
echo   Flutter:  cd flutter_app ^& flutter run
echo.
