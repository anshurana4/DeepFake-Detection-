@echo off
setlocal
cd /d "%~dp0frontend"

where npm >nul 2>nul
if errorlevel 1 (
    echo ERROR: Node.js and npm were not found.
    echo Install Node.js 22 LTS from https://nodejs.org/
    pause
    exit /b 1
)

if not exist "node_modules" (
    echo Installing frontend dependencies...
    call npm install
    if errorlevel 1 (
        echo ERROR: npm dependency installation failed.
        pause
        exit /b 1
    )
)

call npm run dev
pause
