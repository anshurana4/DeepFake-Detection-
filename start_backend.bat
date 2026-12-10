@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\activate.bat" (
    echo Backend environment not found.
    echo First run setup_backend.bat
    pause
    exit /b 1
)

call .venv\Scripts\activate.bat
python backend\app.py
pause
