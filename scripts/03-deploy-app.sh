#!/bin/bash
set -e

# Install Metrics Server
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml

# Wait for Metrics Server to be ready
kubectl -n kube-system rollout status deployment/metrics-server --timeout=120s

# Deploy application
kubectl apply -f ../manifests/00-namespace.yaml
kubectl apply -f ../manifests/01-deployment.yaml
kubectl apply -f ../manifests/02-service.yaml
kubectl apply -f ../manifests/03-hpa.yaml

# Wait for podinfo deployment
kubectl -n eks-lab rollout status deployment/podinfo --timeout=180s