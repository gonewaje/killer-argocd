# Step 1 - Create Application via CLI

First, log in to ArgoCD:

```
ARGOCD_PWD=$(kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d)
argocd login localhost:8080 --username admin --password $ARGOCD_PWD --insecure
```{{exec}}

Create the application using the official ArgoCD guestbook example:

```
argocd app create guestbook \
  --repo https://github.com/argoproj/argocd-example-apps.git \
  --path guestbook \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default
```{{exec}}

List applications to confirm creation:

```
argocd app list
```{{exec}}

The application will show `OutOfSync` because it has not been synced yet.
