@echo off
echo ========================================
echo SETUP PROJECT ON NEW PC
echo ========================================
echo.
echo This guide will help you set up the project on a new computer.
echo.
echo ========================================
echo PREREQUISITES CHECK
echo ========================================
echo.
echo Checking if Node.js is installed...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [X] Node.js is NOT installed
    echo.
    echo Please install Node.js first:
    echo https://nodejs.org/
    echo.
    pause
    exit /b 1
) else (
    echo [OK] Node.js is installed
    node --version
)
echo.
echo Checking if npm is installed...
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [X] npm is NOT installed
    pause
    exit /b 1
) else (
    echo [OK] npm is installed
    npm --version
)
echo.
echo ========================================
echo SETUP STEPS
echo ========================================
echo.
echo Step 1: Install Dependencies
echo ----------------------------
echo This will download all required packages.
echo This may take 2-5 minutes...
echo.
pause
echo.
echo Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Installation failed!
    echo Try running: npm cache clean --force
    echo Then run this script again.
    pause
    exit /b 1
)
echo.
echo [OK] Dependencies installed successfully!
echo.
echo ========================================
echo Step 2: Create .env File
echo ----------------------------
echo.
echo Creating .env file with S3 configuration...
echo VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com > .env
echo.
echo [OK] .env file created!
echo.
echo ========================================
echo Step 3: Start Development Server
echo ----------------------------
echo.
echo The app will open in your browser automatically.
echo Press Ctrl+C to stop the server when done.
echo.
pause
echo.
echo Starting development server...
call npm run dev
