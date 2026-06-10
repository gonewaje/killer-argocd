# Step 2 - Access the ArgoCD UI

Ensure the port-forward is running:

```
kubectl port-forward svc/argocd-server -n argocd 8080:443 > /tmp/argocd-pf.log 2>&1 &
sleep 2
echo "✅ Port-forward started"
```{{exec}}

Verify the port-forward is active:

```
netstat -tulpn 2>/dev/null | grep 8080 || echo "Waiting for port-forward..."
```{{exec}}

Click on the **"Traffic / Ports"** tab in Killercoda and open port **8080**, then log in with:
- **Username:** `admin`
- **Password:** (from Step 1)

Explore the empty ArgoCD dashboard.

If you see a connection error, the ArgoCD pods might still be initializing. Wait 30 seconds and refresh your browser.
