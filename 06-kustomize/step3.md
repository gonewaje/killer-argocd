# Step 3 - Verify Kustomize Deployment

Check the application status:

```
argocd app get kustomize-guestbook
```{{exec}}

List the deployed resources:

```
kubectl get all -n default -l app.kubernetes.io/name=kustomize-guestbook
```{{exec}}

Notice that Kustomize has applied name prefix/suffix and labels as defined in `kustomization.yaml`.

View the full manifest tree in ArgoCD:

```
argocd app resources kustomize-guestbook
```{{exec}}
