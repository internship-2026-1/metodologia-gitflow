import os
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
SECRET_KEY = 'django-insecure-clave-de-prueba'

# --- Lógica de Entornos para Podman ---
ENV_TYPE = os.getenv('ENV_TYPE', 'feature')

if ENV_TYPE == 'prod':
    DEBUG = False
    ALLOWED_HOSTS = ['*'] # En prod real pondrías tu IP/Dominio
else:
    DEBUG = True
    ALLOWED_HOSTS = ['*']

INSTALLED_APPS = [
    'django.contrib.contenttypes',
    'django.contrib.auth',
    'django.contrib.sessions',
    'rest_framework', # Habilitamos DRF
]

ROOT_URLCONF = 'core.urls'
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.sqlite3',
        'NAME': BASE_DIR / 'db.sqlite3',
    }
}