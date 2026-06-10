# Step 2 - Install ArgoCD

Install ArgoCD using the official stable manifests:

```
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```{{exec}}

This command will create all the necessary resources including:
- CustomResourceDefinitions (CRDs)
- ServiceAccounts
- ClusterRoles and ClusterRoleBindings
- ConfigMaps
- Services
- Deployments

Wait for all pods to be ready (this may take 1-2 minutes):

```
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s
```{{exec}}
