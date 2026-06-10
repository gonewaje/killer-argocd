# Step 2 - Deploy Kustomize App via CLI

Log in to ArgoCD:

```
ARGOCD_PWD=$(kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d)
argocd login localhost:8080 --username admin --password $ARGOCD_PWD --insecure
```{{exec}}

Create the Kustomize application:

```
argocd app create kustomize-guestbook \
  --repo https://github.com/argoproj/argocd-example-apps.git \
  --path kustomize-guestbook \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default
```{{exec}}

Sync the application:

```
argocd app sync kustomize-guestbook
argocd app wait kustomize-guestbook --health
```{{exec}}
