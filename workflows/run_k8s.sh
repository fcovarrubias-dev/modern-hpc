#!/bin/bash
set -e

echo "☸️ Starting Minikube..."
minikube start

echo "🔗 Using Minikube Docker..."
eval $(minikube docker-env)

echo "🐳 Building image..."
docker build -t pytorch-k8s -f docker/Dockerfile .

echo "🚀 Deploying job..."
kubectl delete job pytorch-job --ignore-not-found
kubectl apply -f k8s/job.yaml

echo "📜 Logs:"
kubectl logs job/pytorch-job