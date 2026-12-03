# Online Learning Platform — VS Code / Windows / Python 3.15

## Compatibility target
- Windows 10/11 (64-bit)
- Python **3.15.x** (64-bit)
- Django **6.1.3**, the first Django 6.1 patch release with official Python 3.15 compatibility
- Visual Studio Code + Microsoft Python extension

## Setup (no Docker)
1. Install Python 3.15.x from https://www.python.org/downloads/ and enable **Add Python to PATH** and the Python Launcher.
2. Extract the ZIP and open the folder containing `manage.py` in VS Code.
3. Choose Terminal → New Terminal and run `setup_windows.bat`.
4. Start the local site with `run_windows.bat`.
5. Open http://127.0.0.1:8000/ . Health endpoint: http://127.0.0.1:8000/health/ .

The setup script explicitly uses `py -3.15`; it will not silently create a virtual environment with another Python version.

## Manual setup
```powershell
py -3.15 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
copy .env.example .env
python --version
python manage.py check
python manage.py migrate
python manage.py test
```

If PowerShell blocks activation, use `setup_windows.bat` instead.

## Notes
- SQLite is used locally; no separate database server is required.
- Channels uses the in-memory layer unless `REDIS_URL` is configured; this is for local single-process development only.
- Email uses the console backend by default.
- Razorpay remains disabled until you add test credentials to `.env`. Never commit `.env`.
- Python 3.15 compatibility of Django is officially supported from Django 6.1.3. Other third-party dependencies are pinned in `requirements.txt`; the complete installation and runtime test must still be run on the target Windows/Python 3.15 machine.

## Runtime verification
Run `test-vscode-windows.bat` or execute:
```powershell
python --version
python manage.py check
python manage.py migrate --check
python manage.py test
```
Then start the server and test signup/login, course browsing, enrollment, media playback, WebSocket chat and instructor uploads. Payment testing requires Razorpay test credentials.

## Production warning
This local VS Code setup is not by itself a production deployment. Before public hosting, set `DEBUG=0`, configure a strong private `SECRET_KEY`, real `ALLOWED_HOSTS`, HTTPS, persistent database, Redis, SMTP and media storage. Rotate any credentials that existed in the original ZIP.


## Use XAMPP MySQL instead of SQLite
This project now supports XAMPP MySQL. Start MySQL in XAMPP, create `online_learning_platform` in phpMyAdmin, set `DB_ENGINE=mysql` and the `MYSQL_*` variables in `.env`, then run migrations. See `XAMPP_MYSQL_SETUP.md`. XAMPP Apache is not needed; Django serves the website itself.
