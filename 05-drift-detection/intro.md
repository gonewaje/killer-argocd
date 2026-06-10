# Drift Detection & Self-Healing

One of ArgoCD's core features is detecting drift — when the live state of a cluster diverges from the desired state in Git.

In this lab you will:
- Deploy an application
- Manually modify a resource in the cluster (introducing drift)
- Observe ArgoCD detecting the `OutOfSync` state
- Enable self-healing to automatically reconcile drift
