# Step 1 - Create ArgoCD Namespace

ArgoCD requires a dedicated namespace to run its components.

Create the `argocd` namespace:

```
kubectl create namespace argocd
```{{exec}}

Verify the namespace was created:

```
kubectl get namespace argocd
```{{exec}}

You should see the namespace listed with `STATUS: Active`.
