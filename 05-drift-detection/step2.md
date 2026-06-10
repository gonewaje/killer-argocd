# Step 2 - Observe OutOfSync Detection

ArgoCD polls the cluster every 3 minutes by default. Force a refresh to detect drift immediately:

```
argocd app get guestbook --refresh
```{{exec}}

Check the application status:

```
argocd app get guestbook
```{{exec}}

You will see the application is now `OutOfSync`. The diff shows the replica count was changed from 1 to 3.

View the diff:

```
argocd app diff guestbook
```{{exec}}
