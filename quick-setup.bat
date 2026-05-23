@echo off
REM SAS App - Quick Start Script for Windows
REM Run this script to quickly set up the application

echo.
echo ================================
echo   SAS App - Quick Setup
echo ================================
echo.

REM Check if running from correct directory
if not exist "backend" (
    echo Error: backend directory not found
    echo Please run this script from the SAS_APP root directory
    exit /b 1
)

if not exist "flutter_app" (
    echo Error: flutter_app directory not found
    echo Please run this script from the SAS_APP root directory
    exit /b 1
)

echo.
echo [1/4] Starting Backend Setup...
echo.

REM Navigate to backend
cd backend

REM Check if .env exists
if not exist ".env" (
    echo Creating .env file...
    (
        echo DATABASE_URL="mysql://root:password@localhost:3306/sas_app"
        echo JWT_SECRET="your-secret-key-change-in-production"
        echo PORT=5000
        echo NODE_ENV=development
    ) > .env
    echo !!! Created .env file
    echo !!! UPDATE DATABASE_URL before continuing!
    pause
)

REM Install dependencies
echo Installing backend dependencies...
call npm install

REM Run Prisma migrations
echo Running Prisma migrations...
call npx prisma migrate dev --name init

echo.
echo [2/4] Backend setup complete!
echo.

REM Navigate to Flutter app
cd ..\flutter_app

echo [3/4] Starting Flutter Setup...
echo.

REM Get Flutter packages
echo Getting Flutter packages...
call flutter pub get

echo.
echo [4/4] Flutter setup complete!
echo.

echo ================================
echo   Setup Complete!
echo ================================
echo.
echo Next Steps:
echo.
echo 1. Start Backend:
echo    cd backend
echo    npm run start:dev
echo.
echo 2. Start Flutter (new terminal):
echo    cd flutter_app
echo    flutter run
echo.
echo 3. Test the app:
echo    - Create account or use existing credentials
echo    - Select a company and financial year
echo    - View the dashboard
echo.
echo Documentation: See SETUP_GUIDE.md and API_REFERENCE.md
echo.
pause
