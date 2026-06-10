# Kustomize Applications

Kustomize is a tool for customizing Kubernetes manifests. ArgoCD natively supports Kustomize applications — it detects a `kustomization.yaml` file in the path and uses it to generate the final manifests.

In this lab you will:
- Understand Kustomize folder structure
- Deploy a Kustomize application via ArgoCD
- Verify the deployed resources
