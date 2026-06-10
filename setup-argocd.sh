#!/bin/bash
# Auto-provision ArgoCD for labs 2-8
set -e

echo "Installing ArgoCD..."
kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo "Waiting for ArgoCD pods to be ready..."
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s

echo "Exposing ArgoCD server on port 8080..."
kubectl port-forward svc/argocd-server -n argocd 8080:443 &>/tmp/argocd-pf.log &
sleep 3

echo "ArgoCD is ready!"
echo "UI available at: http://localhost:8080"
