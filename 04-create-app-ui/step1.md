# Step 1 - Open the ArgoCD UI

Ensure port-forwarding is active:

```
kubectl port-forward svc/argocd-server -n argocd 8080:443 &>/tmp/argocd-pf.log &
sleep 2 && echo "Ready"
```{{exec}}

Open the UI at **http://localhost:8080** and log in:
- **Username:** `admin`
- **Password:**

```
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d && echo
```{{exec}}
