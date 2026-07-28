#!/bin/bash
set -e

kubectl delete -f ../manifests/03-hpa.yaml --ignore-not-found
kubectl delete -f ../manifests/02-service.yaml --ignore-not-found
kubectl delete -f ../manifests/01-deployment.yaml --ignore-not-found
kubectl delete -f ../manifests/00-namespace.yaml --ignore-not-found

sleep 30  # let the Load Balancer/ENIs fully de-provision

eksctl delete cluster --name eks-lab-cluster --region us-east-1