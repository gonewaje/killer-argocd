# Step 3 - Verify the Deployment

Check the pods deployed in the default namespace:

```
kubectl get pods -n default
```{{exec}}

Check the services:

```
kubectl get svc -n default
```{{exec}}

Inspect the full application details:

```
argocd app get guestbook
```{{exec}}

You should see all resources as `Synced` and `Healthy`.

Clean up (optional):

```
argocd app delete guestbook --yes
```{{exec}}
