# Create Application Using CLI

In this lab you will create an ArgoCD Application using the `argocd` CLI, sync it against a Git repository, and verify the deployment in the cluster.

ArgoCD uses the `Application` CRD to represent a deployed workload. Each application points to a Git source and a destination cluster/namespace.
