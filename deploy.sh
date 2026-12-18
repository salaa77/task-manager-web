#!/bin/sh
# Déploie une version de Task Manager sur cette machine,
# notre deployment target. Utilisation : sh deploy.sh 0.8.0
set -e
IMAGE="sala777/task-manager:$1"

echo "1. Récupérer $IMAGE"
docker pull "$IMAGE"

echo "2. Retirer l'ancienne version"
docker rm -f task-manager 2>/dev/null || true

echo "3. Démarrer la nouvelle version"
docker run -d -p 8080:80 --name task-manager "$IMAGE"

echo "4. Vérifier que l'application répond"
sleep 2
curl -fsS -o /dev/null http://localhost:8080
echo "DEPLOYMENT SUCCESS ✓ $IMAGE"
