#!/bin/bash

REPO="https://github.com/internship-2026-1/metodologia-gitflow.git"
BRANCH=$1
PORT=$2

if [ -z "$BRANCH" ] || [ -z "$PORT" ]; then
    echo "Uso: ./deploy.sh <rama> <puerto>"
    exit 1
fi

# --- Lógica de Entornos ---
if [ "$BRANCH" == "main" ]; then
    ENV="prod"
elif [ "$BRANCH" == "develop" ]; then
    ENV="test"
else
    ENV="feature"
fi

IMAGE_NAME="django-${ENV}-${BRANCH//\//-}"

echo "🛠️  Construyendo entorno de [$ENV] para la rama [$BRANCH]..."

# Construcción con Podman
podman build \
    --build-arg REPO_URL=$REPO \
    --build-arg BRANCH=$BRANCH \
    --build-arg ENV_TYPE=$ENV \
    -t $IMAGE_NAME -f Dockerfile .

echo "🚀 Iniciando servidor en http://localhost:$PORT (Entorno: $ENV)"

# Ejecución (usamos --rm para que no deje basura al detenerlo)
podman run -d \
    --rm \
    --name "app-${BRANCH//\//-}" \
    -p $PORT:8000 \
    -e ENV_TYPE=$ENV \
    $IMAGE_NAME