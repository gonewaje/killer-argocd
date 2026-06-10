# Step 1 - Create an AppProject

An AppProject is a CRD that groups applications. Create one:

```
cat > /tmp/my-project.yaml << 'EOF'
apiVersion: argoproj.io/v1alpha1
kind: AppProject
metadata:
  name: my-project
  namespace: argocd
spec:
  description: My custom project
  sourceRepos:
  - 'https://github.com/argoproj/argocd-example-apps.git'
  destinations:
  - namespace: 'default'
    server: https://kubernetes.default.svc
  clusterResourceWhitelist:
  - group: '*'
    kind: '*'
EOF
kubectl apply -f /tmp/my-project.yaml
```{{exec}}

Verify the project was created:

```
kubectl get appproject -n argocd
```{{exec}}

View project details:

```
argocd proj list
```{{exec}}
