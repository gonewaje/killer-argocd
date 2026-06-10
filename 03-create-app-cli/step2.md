# Step 2 - Sync the Application

Sync the application to deploy it to the cluster:

```
argocd app sync guestbook
```{{exec}}

Watch the sync progress:

```
argocd app wait guestbook --sync
```{{exec}}

Check application status:

```
argocd app get guestbook
```{{exec}}

The application should now be `Synced` and `Healthy`.
