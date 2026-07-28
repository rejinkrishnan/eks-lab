#!/bin/bash
set -e

kubectl get nodes -o wide
kubectl -n eks-lab get pods -o wide

POD=$(kubectl -n eks-lab get pods -l app=podinfo -o jsonpath='{.items[0].metadata.name}')

kubectl -n eks-lab describe pod "$POD"
kubectl -n eks-lab logs "$POD"

kubectl -n eks-lab get svc podinfo-svc
kubectl -n eks-lab get hpa
kubectl -n eks-lab port-forward svc/podinfo-svc 8080:80