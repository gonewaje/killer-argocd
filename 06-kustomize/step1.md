# Step 1 - Understand Kustomize Structure

A Kustomize application typically has this structure:

```
kustomize/
├── base/
│   ├── kustomization.yaml
│   ├── deployment.yaml
│   └── service.yaml
└── overlays/
    ├── dev/
    │   └── kustomization.yaml
    └── prod/
        └── kustomization.yaml
```

The `base` folder holds common resources. Overlays customize them per environment.

The ArgoCD example apps repository contains a Kustomize example. Preview what Kustomize would generate:

```
kubectl kustomize https://github.com/argoproj/argocd-example-apps//kustomize-guestbook
```{{exec}}
