# Step 1 - Retrieve Initial Admin Password

ArgoCD generates an initial admin password and stores it as a Kubernetes secret.

Retrieve and decode the password:

```
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d && echo
```{{exec}}

Save this password — you will need it in the next steps.

> **Username:** `admin`
