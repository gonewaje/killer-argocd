# Step 1 - Verify ArgoCD is Ready & Retrieve Admin Password

First, verify that ArgoCD pods are running. They should be ready by now from the background provisioning:

```
kubectl get pods -n argocd -w
```{{exec}}

Wait until all pods show `Running` and `Ready 1/1`. Once they're ready, press `Ctrl+C` to exit the watch.

Check the status again:

```
kubectl get pods -n argocd
```{{exec}}

Once all pods are `Running`, retrieve and decode the initial admin password:

```
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d && echo
```{{exec}}

Copy and save this password — you will need it in the next steps.

> **Username:** `admin`
> **Password:** (the password you just retrieved)
