# Base image avec Python
FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1
ENV PYTHONUTF8=1

# Installer dbt et le driver PostgreSQL
RUN pip install --no-cache-dir dbt-postgres psycopg2-binary

# Installer git
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Créer un dossier pour le projet
WORKDIR /app

#Copier les fichiers du projet dans le conteneur
COPY . /app

# Par défaut, lancer un shell bash
CMD ["/bin/bash"]