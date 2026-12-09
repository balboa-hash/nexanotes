
# Étape 1 : installation des dépendances
FROM python:3.12-slim AS build

WORKDIR /app

RUN python -m venv /venv \
    && /venv/bin/pip install --no-cache-dir --upgrade pip

COPY requirements.txt .

RUN /venv/bin/pip install --no-cache-dir -r requirements.txt \
    && /venv/bin/pip install --no-cache-dir --upgrade pip setuptools


# Étape 2 : image d'exécution minimale
FROM python:3.12-slim

# Mise à jour des paquets système
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# Création de l'utilisateur non-root
RUN useradd --uid 10001 --no-create-home --shell /usr/sbin/nologin app

WORKDIR /app

COPY --from=build /venv /venv
COPY app/ app/
COPY wsgi.py .

# Configuration de l'environnement
ENV PATH="/venv/bin:$PATH" \
    PYTHONDONTWRITEBYTECODE=1 \
    NEXANOTES_DB=/tmp/nexanotes.db \
    HOME=/tmp/gunicorn-home

# Préparation des permissions
RUN chmod 1777 /tmp \
    && mkdir -p /tmp/gunicorn-home \
    && chown 10001:10001 /tmp/gunicorn-home

USER 10001

EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=3s \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health')"

CMD ["gunicorn", "-b", "0.0.0.0:5000", "wsgi:app"]
