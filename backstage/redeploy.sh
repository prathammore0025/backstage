#!/bin/bash

set -e

echo "========================================="
echo "Starting Backstage redeployment..."
echo "========================================="

echo "[1/10] Removing old Docker image..."
docker rmi backstage:latest -f || true

echo "[2/10] Changing directory..."
cd /home/prathamesh/backstage/backstage || {
  echo "Backstage directory not found!"
  exit 1
}

echo "[3/10] Cleaning old build artifacts..."
sudo rm -rf packages/app/dist
sudo rm -rf packages/backend/dist
sudo rm -rf node_modules/.cache

echo "[4/10] Running yarn clean..."
yarn clean

echo "[5/10] Installing dependencies..."
yarn install --immutable

echo "[6/10] Running TypeScript checks..."
yarn tsc

echo "[7/10] Building backend..."
yarn build:backend

echo "[8/10] Building Docker image..."
yarn build-image

echo "[9/10] Exporting and importing image into K3s..."
docker save backstage:latest -o backstage.tar
k3s ctr images import backstage.tar

echo "[10/10] Restarting Kubernetes deployment..."
kubectl rollout restart deployment backstage -n backstage

echo "Waiting for rollout to complete..."
kubectl rollout status deployment backstage -n backstage

echo "========================================="
echo "Backstage redeployment completed successfully!"
echo "========================================="
