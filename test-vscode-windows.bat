@echo off
setlocal
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe (
  echo Run setup-vscode-windows.bat first.
  pause
  exit /b 1
)
echo === Python syntax compilation ===
.venv\Scripts\python.exe -m compileall -q .
if errorlevel 1 goto :fail
echo === Django system check ===
.venv\Scripts\python.exe manage.py check
if errorlevel 1 goto :fail
echo === Database migrations check ===
.venv\Scripts\python.exe manage.py makemigrations --check --dry-run
if errorlevel 1 goto :fail
echo === Django tests ===
.venv\Scripts\python.exe manage.py test
if errorlevel 1 goto :fail
echo All available local checks passed.
pause
exit /b 0
:fail
echo One or more checks failed. Copy the full terminal output for diagnosis.
pause
exit /b 1
