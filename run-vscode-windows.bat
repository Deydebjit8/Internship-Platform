@echo off
setlocal
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe (
  echo Virtual environment not found. Run setup_windows.bat first.
  pause
  exit /b 1
)
echo Verifying Python version...
.venv\Scripts\python.exe -c "import sys; assert sys.version_info[:2] == (3, 15), f'Expected Python 3.15, found {sys.version.split()[0]}'"
if errorlevel 1 goto :fail
echo Applying migrations...
.venv\Scripts\python.exe manage.py migrate
if errorlevel 1 goto :fail
echo Starting website at http://127.0.0.1:8000/
.venv\Scripts\python.exe manage.py runserver 127.0.0.1:8000
exit /b 0
:fail
echo Startup checks failed. Resolve the error above.
pause
exit /b 1
