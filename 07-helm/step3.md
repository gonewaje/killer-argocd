# Step 3 - Override Helm Values

When creating or updating an application, you can override Helm values using `--helm-set`.

Update the application with a custom value:

```
argocd app set helm-guestbook \
  --helm-set replicaCount=3
```{{exec}}

Sync to apply the changes:

```
argocd app sync helm-guestbook
```{{exec}}

Verify the replica count changed:

```
kubectl get deployment -n default -l app=helm-guestbook
```{{exec}}

Check the application details:

```
argocd app get helm-guestbook
```{{exec}}

Resources should reflect the Helm override.
