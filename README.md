# Online Learning Platform (Django)

A Python/Django online learning platform with student accounts, course enrolment, recorded lectures, live-class/chat components, feedback and optional Razorpay checkout. This repository contains the internship project source and local setup instructions.

## Project features

- Student account registration, login and authentication.
- Course listings and enrolment workflows.
- Recorded lecture access.
- Live-class and chat components.
- Student feedback.
- Optional Razorpay checkout (requires test credentials).

## Technology and local configuration

- **Backend:** Python 3.15.x and Django 6.1.3.
- **Local database:** SQLite by default.
- **Optional database:** MySQL through XAMPP; see [XAMPP_MYSQL_SETUP.md](XAMPP_MYSQL_SETUP.md).
- **Realtime components:** Django Channels; the in-memory channel layer is the local default. Configure Redis for a suitable multi-process deployment.
- **Payments:** Razorpay integration remains disabled until test credentials are configured in `.env`.

## Run locally in VS Code on Windows (no Docker required)

See **[README_VSCODE.md](README_VSCODE.md)** for prerequisites, setup, manual installation, runtime checks and production notes.

Quick start:

1. Extract the repository and open the folder containing `manage.py` in VS Code.
2. Run `setup_windows.bat` once.
3. Start the app with `run_windows.bat`.
4. Open http://127.0.0.1:8000/.

The setup script explicitly uses Python 3.15; it does not silently create the virtual environment with another Python version.

## Verification

Run these commands from the project root after activating the virtual environment:

```powershell
python --version
python manage.py check
python manage.py migrate --check
python manage.py test
```

For the full local workflow, also use `test-vscode-windows.bat` and follow the manual feature checks in [README_VSCODE.md](README_VSCODE.md).

## Database options

- **SQLite:** default for local development; no separate database server is required.
- **XAMPP MySQL:** start MySQL in XAMPP, create the `online_learning_platform` database in phpMyAdmin, configure the `DB_ENGINE` and `MYSQL_*` values in `.env`, then run Django migrations. Follow [XAMPP_MYSQL_SETUP.md](XAMPP_MYSQL_SETUP.md). XAMPP Apache is not required; Django serves the application.

## Important notes

- Django 6.1.3 is the version identified in the setup guide for Python 3.15 compatibility. Third-party packages must still be installed and tested in the target environment.
- Channels' in-memory layer and SQLite defaults are intended for local, single-process development.
- Email uses the console backend until SMTP is configured.
- Payment testing requires Razorpay test credentials.
- Do not commit `.env`, database files, uploaded media, or credentials.
- Local setup is not equivalent to production deployment. Before public hosting, configure production settings, HTTPS, a persistent database, Redis, SMTP and media storage; rotate any credentials that existed in an earlier project archive.

## Internship project

**Web Development Intern — Smart Nuts and Bolts (SNB)**  
Remote · Tirupati, Andhra Pradesh · June 2023 – July 2023

This repository documents the online learning platform developed during the internship.
