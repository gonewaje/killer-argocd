# Step 2 - Deploy Helm App via CLI

Log in to ArgoCD:

```
ARGOCD_PWD=$(kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d)
argocd login localhost:8080 --username admin --password $ARGOCD_PWD --insecure
```{{exec}}

The ArgoCD example apps repo also has a Helm chart. Create the application:

```
argocd app create helm-guestbook \
  --repo https://github.com/argoproj/argocd-example-apps.git \
  --path helm-guestbook \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default
```{{exec}}

Sync the application:

```
argocd app sync helm-guestbook
argocd app wait helm-guestbook --health
```{{exec}}
