# ArgoCD End User Scenarios for Killercoda

A hands-on Killercoda course designed to teach ArgoCD from installation to day-to-day GitOps operations.

## Overview

This course guides learners through the complete ArgoCD workflow:

- Installing ArgoCD
- Accessing the ArgoCD UI
- Logging in with the ArgoCD CLI
- Creating Applications using CLI
- Creating Applications using UI
- Deploying Plain Manifests
- Deploying Kustomize Applications
- Deploying Helm Applications
- Understanding Drift Detection and Self-Healing
- Creating and Managing AppProjects
- Enabling Auto Sync

## Learning Objectives

After completing this course, learners will be able to:

- Understand GitOps fundamentals
- Install and configure ArgoCD
- Access and manage applications through the UI and CLI
- Deploy workloads using different manifest formats
- Understand reconciliation and drift detection
- Implement self-healing applications
- Organize applications using AppProjects
- Configure automated synchronization

## Course Structure

```text
01-install-argocd
02-access-ui-cli-login
03-create-app-cli
04-create-app-ui
05-drift-detection
06-kustomize
07-helm
08-project-autosync
```

## Lab Descriptions

### Lab 1 - Install ArgoCD

Topics:

- Create ArgoCD namespace
- Install ArgoCD
- Verify ArgoCD components

### Lab 2 - Access UI & CLI Login

Topics:

- Retrieve initial admin password
- Access ArgoCD UI
- Login using ArgoCD CLI

### Lab 3 - Create Application Using CLI

Topics:

- Create an Application using CLI
- Sync application
- Verify deployment

### Lab 4 - Create Application Using UI

Topics:

- Create an Application through ArgoCD UI
- Configure source repository
- Configure destination cluster and namespace

### Lab 5 - Drift Detection & Self-Healing

Topics:

- Manual cluster changes
- OutOfSync detection
- Self-healing
- Reconciliation loop

### Lab 6 - Kustomize Applications

Topics:

- Kustomize structure
- Deploy Kustomize applications using ArgoCD

### Lab 7 - Helm Applications

Topics:

- Helm charts
- Values overrides
- Deploy Helm applications using ArgoCD

### Lab 8 - AppProjects & Auto Sync

Topics:

- Create AppProjects
- Restrict repositories and destinations
- Configure Auto Sync
- Configure Prune
- Configure Self-Heal

## Repository Structure

```text
.
├── course.json
│
├── 01-install-argocd
├── 02-access-ui-cli-login
├── 03-create-app-cli
├── 04-create-app-ui
├── 05-drift-detection
├── 06-kustomize
├── 07-helm
└── 08-project-autosync
```

## Prerequisites

Learners should have basic knowledge of:

- Linux commands
- Git
- Kubernetes fundamentals
- YAML manifests

## Environment

Each scenario runs on a Kubernetes environment provided by Killercoda.

Lab 1 performs a manual ArgoCD installation.

Labs 2-8 automatically provision ArgoCD during environment startup to allow learners to focus on ArgoCD features rather than installation.

## ArgoCD UI

The ArgoCD UI is exposed on:

```text
http://localhost:8080
```

through Killercoda's port forwarding mechanism.

## Git Repository

This course uses the following GitOps repository:

```text
https://github.com/<your-org>/<your-gitops-repo>
```

Repository structure example:

```text
gitops-demo/
├── plain-manifest
├── kustomize
├── helm
└── autosync
```
