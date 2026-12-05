# Image Python légère
FROM python:3.12-slim

# Pas de fichiers .pyc, logs affichés en direct
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=5000 \
    DATA_FILE=/app/data/tasks.json

WORKDIR /app

# Installer les dépendances d'abord (meilleur cache Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code de l'application
COPY app.py .
COPY static ./static

# Dossier de données (monté en volume)
RUN mkdir -p /app/data

EXPOSE 5000

# Serveur de production gunicorn
CMD ["sh", "-c", "gunicorn --bind 0.0.0.0:${PORT} --workers 2 app:app"]
