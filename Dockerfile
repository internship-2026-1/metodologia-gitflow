FROM python:3.11-slim

# Evitar que Python genere archivos .pyc y que el buffer se llene
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

WORKDIR /app

# Instalamos git y dependencias de sistema para psycopg2 (si usaras DB)
RUN apt-get update && apt-get install -y \
    git \
    gcc \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

ARG REPO_URL
ARG BRANCH=main
ARG ENV_TYPE=feature

# Inyectamos el tipo de entorno como variable real del contenedor
ENV ENV_TYPE=${ENV_TYPE}

# Clonar la rama específica
RUN git clone --single-branch --branch ${BRANCH} ${REPO_URL} .

RUN echo "Contenido de /app:" && ls -R /app

# Actualizamos pip e instalamos
RUN pip install --no-cache-dir --upgrade pip
RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 8000

# Script de arranque (migraciones y server)
CMD python manage.py runserver 0.0.0.0:8000