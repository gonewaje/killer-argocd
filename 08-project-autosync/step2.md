# Step 2 - Configure RBAC Restrictions

Log in to ArgoCD first:

```
ARGOCD_PWD=$(kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d)
argocd login localhost:8080 --username admin --password $ARGOCD_PWD --insecure
```{{exec}}

Now create an application using the `my-project` project:

```
argocd app create guestbook-proj \
  --repo https://github.com/argoproj/argocd-example-apps.git \
  --path guestbook \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default \
  --project my-project
```{{exec}}

Sync the application:

```
argocd app sync guestbook-proj
argocd app wait guestbook-proj --health
```{{exec}}

Check the application is using the `my-project` project:

```
argocd app get guestbook-proj | grep "project:"
```{{exec}}
