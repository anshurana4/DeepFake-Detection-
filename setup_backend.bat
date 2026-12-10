@echo off
setlocal
cd /d "%~dp0"

echo Creating Python virtual environment...
py -3.11 -m venv .venv
if errorlevel 1 (
    echo ERROR: Python 3.11 was not found.
    echo Install Python 3.11 from https://www.python.org/downloads/
    echo Make sure the Python Launcher is installed, then run this file again.
    pause
    exit /b 1
)

call .venv\Scripts\activate.bat
python -m pip install --upgrade pip
if errorlevel 1 goto :error

echo Installing the CPU version of PyTorch. This may take several minutes.
python -m pip install torch torchvision --index-url https://download.pytorch.org/whl/cpu
if errorlevel 1 goto :error

echo Installing the remaining backend dependencies...
python -m pip install -r requirements.txt
if errorlevel 1 goto :error

echo.
echo Backend setup completed successfully.
echo You can now run start_backend.bat
pause
exit /b 0

:error
echo.
echo ERROR: Dependency installation failed. Read the error above.
pause
exit /b 1
