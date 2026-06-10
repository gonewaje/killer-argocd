# Step 3 - Enable Self-Healing

Enable automated self-healing so ArgoCD automatically reverts manual changes:

```
argocd app set guestbook --self-heal
```{{exec}}

Now introduce drift again:

```
kubectl scale deployment guestbook-ui --replicas=5 -n default
```{{exec}}

Wait a few seconds and check the replica count — ArgoCD will revert it automatically:

```
sleep 10 && kubectl get deployment guestbook-ui -n default
```{{exec}}

Check application status:

```
argocd app get guestbook
```{{exec}}

The application should be back to `Synced` and `Healthy` with 1 replica.
