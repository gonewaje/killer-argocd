# Step 3 - Enable Auto Sync

Enable auto-sync on the application:

```
argocd app set guestbook-proj --sync-policy automated
```{{exec}}

Also enable self-heal and prune to automatically reconcile drift:

```
argocd app set guestbook-proj --auto-prune --self-heal
```{{exec}}

Check the sync policy:

```
argocd app get guestbook-proj | grep -A 10 "Sync Policy:"
```{{exec}}

Now any commit to the Git repository will automatically sync to the cluster without manual intervention.

Test: Make a manual change and watch it auto-heal within seconds:

```
kubectl scale deployment guestbook-ui --replicas=5 -n default
sleep 10
kubectl get deployment guestbook-ui -n default
```{{exec}}

The replica count should revert to 1 automatically due to the sync policy.
