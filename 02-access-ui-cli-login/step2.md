# Step 2 - Access the ArgoCD UI

Ensure the port-forward is running:

```
kubectl port-forward svc/argocd-server -n argocd 8080:443 &>/tmp/argocd-pf.log &
sleep 2
echo "Port-forward started"
```{{exec}}

Open the **Traffic / Ports** tab and navigate to port **8080**, then log in with:
- **Username:** `admin`
- **Password:** (from Step 1)

Explore the empty ArgoCD dashboard.
