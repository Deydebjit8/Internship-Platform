# Online Learning Platform (Django)

This is a Python/Django online learning platform with courses, student accounts, enrollments, recorded lectures, live-class/chat components, feedback and optional Razorpay checkout.

## Run locally in VS Code on Windows (no Docker required)

See **[README_VSCODE.md](README_VSCODE.md)**. Quick start: run `setup_windows.bat` once, then `run_windows.bat`. Open http://127.0.0.1:8000/.

## Checks

```powershell
python manage.py check
python manage.py migrate --check
python manage.py test
```

## Notes

- SQLite and Django Channels' in-memory layer are the defaults for local development.
- Email uses the console backend until SMTP is configured.
- Razorpay checkout requires test credentials in `.env`; without them, checkout displays a configuration message.
- Do not commit `.env`, database files, uploaded media, or credentials.
- Docker files are retained for optional future use; Docker is not required for the VS Code workflow.
- Local setup is not equivalent to production deployment. See `README_VSCODE.md` for production requirements.
