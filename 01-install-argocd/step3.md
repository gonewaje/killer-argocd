# Step 3 - Verify ArgoCD Components

Check all ArgoCD pods are running:

```
kubectl get pods -n argocd
```{{exec}}

You should see the following pods in `Running` state:
- `argocd-application-controller-*`
- `argocd-applicationset-controller-*`
- `argocd-dex-server-*`
- `argocd-notifications-controller-*`
- `argocd-redis-*`
- `argocd-repo-server-*`
- `argocd-server-*`

Check the ArgoCD services:

```
kubectl get svc -n argocd
```{{exec}}

Check the CRDs installed by ArgoCD:

```
kubectl get crd | grep argoproj
```{{exec}}

You should see CRDs for `applications`, `appprojects`, `applicationsets`, and `applicationsetgenerators`.
