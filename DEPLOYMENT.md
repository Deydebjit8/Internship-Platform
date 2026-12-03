# Deployment and runtime validation

## Local runtime validation
```bash
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# Linux/macOS: source .venv/bin/activate
pip install -r requirements.txt
python manage.py check
python manage.py migrate --run-syncdb --noinput
python manage.py test
python manage.py runserver
```

Open `/health/` and `/` in a browser. For WebSockets, use the ASGI server (Daphne), not Django's development server.

## Docker validation
```bash
cp .env.example .env
# Set SECRET_KEY and ALLOWED_HOSTS in .env
docker compose up --build -d
docker compose ps
curl -f http://localhost:8000/health/
docker compose logs --tail=200 web
```

## Validation performed on the supplied archive
- Python source compilation: run as part of the packaging audit.
- Full Django runtime test: **not executed in this environment** because Django and several application dependencies were not preinstalled and outbound package installation is unavailable.
- Docker image build / live HTTP test: **not executed** for the same dependency/network limitation.

Do not describe the application as runtime-tested or production-certified until the commands above pass on a machine with Docker or package access.
