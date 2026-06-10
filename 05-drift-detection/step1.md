# Step 1 - Deploy Application and Introduce Drift

Log in and create the guestbook application:

```
ARGOCD_PWD=$(kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d)
argocd login localhost:8080 --username admin --password $ARGOCD_PWD --insecure
argocd app create guestbook \
  --repo https://github.com/argoproj/argocd-example-apps.git \
  --path guestbook \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace default
argocd app sync guestbook
argocd app wait guestbook --health
```{{exec}}

Now introduce drift by manually changing the replica count:

```
kubectl scale deployment guestbook-ui --replicas=3 -n default
```{{exec}}

Check the current replica count:

```
kubectl get deployment guestbook-ui -n default
```{{exec}}
