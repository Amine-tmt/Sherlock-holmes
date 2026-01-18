FROM python:3.12-slim

# Installer SWI-Prolog
RUN apt-get update && \
    apt-get install -y swi-prolog && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Dossier de travail
WORKDIR /app

# Copier les fichiers
COPY . /app

# Installer les dépendances Python
RUN pip install --no-cache-dir -r requirements.txt

# Exposer le port Render
EXPOSE 10000

# Lancer Flask avec Gunicorn
CMD ["gunicorn", "app:app", "--bind", "0.0.0.0:10000"]
