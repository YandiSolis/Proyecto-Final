#!/bin/bash

# Preguntar qué versión quieres subir (ej: v2, v3, v4)
echo "🚀 ¿Qué versión vas a subir? (ej: v5):"
read VERSION

# 1. Entrar a la carpeta de catálogo, construir y subir
echo "📦 Procesando CATÁLOGO..."
cd services/catalog
docker build -t catalog-service:$VERSION .
docker tag catalog-service:$VERSION registry.digitalocean.com/yandi-music/catalog-service:$VERSION
docker push registry.digitalocean.com/yandi-music/catalog-service:$VERSION
cd ../../

# 2. Actualizar el archivo YAML automáticamente
echo "📝 Actualizando Kubernetes..."
sed -i "s/catalog-service:v[0-9]*/catalog-service:$VERSION/g" catalog-dep.yaml

# 3. Aplicar a Kubernetes
kubectl apply -f catalog-dep.yaml

echo "✅ ¡Listo! Tu versión $VERSION ya está volando en la nube."
