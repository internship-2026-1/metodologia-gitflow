import os
from django.urls import path
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hola_mundo(request):
    env = os.getenv('ENV_TYPE', 'feature')
    
    mensajes = {
        'prod': '🚀 Estás en el Entorno de PRODUCCIÓN (Simulado) prueba',
        'test': '🧪 Estás en el Entorno de TESTING (Develop) prueba',
        'feature': '🛠️ Estás en una Rama de FEATURE prueba'
    }

    return Response({
        "status": "OK",
        "mensaje": mensajes.get(env, "Entorno desconocido"),
        "rama_env": env,
        "api": "Django Rest Framework"
    })

urlpatterns = [
    path('', hola_mundo),
]