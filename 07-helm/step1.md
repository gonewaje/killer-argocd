# Step 1 - Helm Basics

A Helm chart has this typical structure:

```
my-chart/
├── Chart.yaml          # Chart metadata
├── values.yaml         # Default values
├── templates/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ...
└── charts/             # Dependencies
```

When you deploy a chart, Helm renders the templates using `values.yaml` (and any overrides).

List available Helm repositories:

```
helm repo list
```{{exec}}

Add a popular Helm repo (if not already added):

```
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update
```{{exec}}

Search for charts:

```
helm search repo bitnami | head -20
```{{exec}}
