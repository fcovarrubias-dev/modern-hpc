#!/bin/bash

echo "🧹 Cleaning Docker..."

# eliminar contenedores parados
docker container prune -f

# eliminar imágenes dangling
docker image prune -f

# eliminar volúmenes no usados
docker volume prune -f

echo "✅ Docker cleaned"