# Online Learning Platform

[![Django checks](https://github.com/Deydebjit8/Internship-Platform/actions/workflows/django-checks.yml/badge.svg)](https://github.com/Deydebjit8/Internship-Platform/actions/workflows/django-checks.yml)

A Django-based online learning platform built as part of a **Web Development Internship at Smart Nuts and Bolts (SNB)**. The project brings together student account management, course discovery and enrolment, recorded learning content, live-class/chat components, and feedback functionality in one web application.

> **Internship:** Web Development Intern — Smart Nuts and Bolts (SNB)  
> **Period:** June 2023 – July 2023  
> **Work arrangement:** Remote · Tirupati, Andhra Pradesh  
> **Author:** Debjit Dey

## Project overview

The application is designed to support an online learning workflow. Students can create accounts, browse available courses, enrol in courses and access learning-related features. The repository includes the Django application source and instructions for running the project locally on Windows using Visual Studio Code.

This repository is an internship project and learning implementation. Its local development setup should not be treated as evidence of a production-hosted service.

## Key features

- **Student accounts:** registration, login and authentication.
- **Course management workflow:** course listings and student enrolment.
- **Learning content:** access to recorded lectures.
- **Live interaction components:** live-class and chat functionality using Django Channels.
- **Feedback:** student feedback functionality.
- **Payment integration:** optional Razorpay checkout support; payment testing requires Razorpay test credentials and configuration.

## Database design

![Entity-relationship diagram of the platform's database](erd.png)

## Technology stack

| Area | Technologies |
|---|---|
| Backend | Python, Django |
| Frontend | HTML, CSS, JavaScript |
| Database | SQLite by default; optional MySQL |
| Real-time features | Django Channels, Daphne |
| Payment integration | Razorpay (optional/test configuration) |
| Local development | Windows with Visual Studio Code, or macOS/Linux/Docker (see below) |
| Optional database environment | XAMPP MySQL |

## Application setup

### Requirements

- Windows 10/11 (64-bit)
- Python 3.15.x (64-bit)
- Visual Studio Code and the Microsoft Python extension
- Git (optional, for cloning the repository)

The project pins its dependencies in [requirements.txt](requirements.txt). Django 6.1.3 is the configured baseline in that file; Django 6.1.3 added Python 3.15 compatibility. Check and update pinned dependencies to the latest supported patch releases before using the project in a public deployment.

### Run locally in VS Code (without Docker)

1. Clone or download this repository.
2. Open the project folder containing `manage.py` in Visual Studio Code.
3. Install Python 3.15.x and enable the Python Launcher.
4. Run `setup_windows.bat` from the VS Code terminal.
5. Start the application with `run_windows.bat`.
6. Open [http://127.0.0.1:8000/](http://127.0.0.1:8000/).

For manual installation, troubleshooting and runtime checks, follow **[README_VSCODE.md](README_VSCODE.md)**.

### Run on macOS or Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env          # set SECRET_KEY and ALLOWED_HOSTS
python manage.py migrate --run-syncdb --noinput
python manage.py runserver    # http://127.0.0.1:8000/
```

For a production-style run of the live-class and chat features, use the ASGI server: `daphne -b 127.0.0.1 -p 8000 myproject.asgi:application`. The Linux audio packages used by the Docker image (`portaudio`, `ffmpeg`) are only needed for the optional media features in `requirements-media-optional.txt`.

### Run with Docker (any platform)

```bash
cp .env.example .env          # set SECRET_KEY and ALLOWED_HOSTS
docker compose up --build -d
curl -f http://localhost:8000/health/
```

This starts the web container (Daphne) and Redis. See **[DEPLOYMENT.md](DEPLOYMENT.md)** for the validation steps and what has and has not been tested.

### Database configuration

- **SQLite:** the default local database; no separate database server is needed.
- **XAMPP MySQL:** an optional alternative. Start MySQL from the XAMPP Control Panel, create the `online_learning_platform` database, configure the `MYSQL_*` values in `.env`, and run migrations. Follow **[XAMPP_MYSQL_SETUP.md](XAMPP_MYSQL_SETUP.md)**.

XAMPP Apache is not required. Django runs the web application.

## Verification

After installing dependencies and activating the virtual environment, run these commands from the project directory:

```powershell
python --version
python manage.py check
python manage.py migrate --check
python manage.py test
```

You can also run `test-vscode-windows.bat` and follow the manual feature checks in [README_VSCODE.md](README_VSCODE.md).

These are verification instructions, not a claim that every environment or feature has already passed a runtime test. Third-party package compatibility and optional integrations should be tested on the target machine.

## Configuration and deployment notes

- Copy `.env.example` to `.env` and keep secrets and credentials out of version control.
- Razorpay checkout requires test credentials and remains unavailable until configured.
- The default in-memory Channels layer and SQLite configuration are intended for local, single-process development.
- Email uses the console backend unless SMTP is configured.
- Before public hosting, configure production settings, `DEBUG=False`, a private `SECRET_KEY`, valid `ALLOWED_HOSTS`, HTTPS, a persistent database, Redis where required, SMTP and media storage.
- Review and rotate any credentials that may have been present in earlier project archives.

## Repository guides

- [VS Code / Windows setup and runtime checks](README_VSCODE.md)
- [XAMPP MySQL configuration](XAMPP_MYSQL_SETUP.md)
- [Deployment and runtime validation](DEPLOYMENT.md)
- [Python dependencies](requirements.txt)

---

*Project work completed in the context of the Smart Nuts and Bolts (SNB) Web Development Internship, June–July 2023.*
