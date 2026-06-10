# Step 3 - Login Using ArgoCD CLI

Install the ArgoCD CLI:

```
curl -sSL -o /usr/local/bin/argocd \
  https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64 \
  && chmod +x /usr/local/bin/argocd
```{{exec}}

Verify:

```
argocd version --client
```{{exec}}

Log in (using `--insecure` for self-signed certs):

```
ARGOCD_PWD=$(kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d)
argocd login localhost:8080 --username admin --password $ARGOCD_PWD --insecure
```{{exec}}

Confirm login:

```
argocd account get-user-info
```{{exec}}
