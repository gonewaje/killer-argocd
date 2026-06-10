#!/bin/bash
set +x

echo "Provisioning ArgoCD..."

kubectl create namespace argocd \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl apply -n argocd \
  -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml \
  > /tmp/argocd-install.log 2>&1

echo "Waiting for ArgoCD components to become ready..."

kubectl wait \
  --for=condition=Available \
  deployment/argocd-server \
  -n argocd \
  --timeout=300s

kubectl wait \
  --for=condition=Ready \
  pod --all \
  -n argocd \
  --timeout=300s

echo ""
echo "=================================="
echo " ArgoCD is ready"
echo "=================================="
echo ""

kubectl get pods -n argocd