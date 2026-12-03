@echo off
setlocal
cd /d "%~dp0"
echo Checking for Python 3.15...
py -3.15 --version >nul 2>&1
if errorlevel 1 (
  echo Python 3.15 was not found.
  echo Install the latest Python 3.15.x (64-bit) from https://www.python.org/downloads/
  echo During installation enable Add Python to PATH and the Python Launcher.
  pause
  exit /b 1
)
echo Creating Python 3.15 virtual environment...
if not exist .venv py -3.15 -m venv .venv
if errorlevel 1 goto :error
echo Upgrading pip...
.venv\Scripts\python.exe -m pip install --upgrade pip
if errorlevel 1 goto :error
echo Installing Python 3.15 compatible dependencies...
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 goto :error
if not exist .env copy .env.example .env >nul
echo Running Django checks...
.venv\Scripts\python.exe manage.py check
if errorlevel 1 goto :error
echo Applying database migrations...
.venv\Scripts\python.exe manage.py migrate
if errorlevel 1 goto :error
echo.
echo Setup completed. Run run_windows.bat to start the website.
pause
exit /b 0
:error
echo.
echo Setup failed. Copy the full error output and share it for troubleshooting.
pause
exit /b 1
