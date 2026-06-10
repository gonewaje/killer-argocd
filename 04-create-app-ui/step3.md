# Step 3 - Sync and Verify via UI

In the ArgoCD UI:

1. Click on the `guestbook-ui` application tile
2. Click **SYNC** → **SYNCHRONIZE**
3. Watch the resources turn green as they are deployed

Verify from the CLI as well:

```
argocd app list
```{{exec}}

```
kubectl get pods -n default
```{{exec}}

All resources should show as `Synced` and `Healthy`.
