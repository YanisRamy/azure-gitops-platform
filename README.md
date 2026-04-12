# Azure GitOps Platform

Production-grade cloud platform deployed on Azure, built from scratch using modern DevOps practices: Infrastructure as Code, GitOps, full-stack observability, and chaos engineering.


## Architecture

![Architecture](docs/screenshots/architecture.png)

## Tech Stack

| Category | Tools |
|----------|-------|
| Cloud | Microsoft Azure |
| IaC | Terraform |
| Orchestration | Kubernetes (AKS) |
| GitOps | ArgoCD |
| CI/CD | GitHub Actions |
| Registry | Azure Container Registry |
| Metrics | Prometheus |
| Dashboards | Grafana |
| Logs | Loki + Promtail |
| Resilience | Chaos Mesh |
| Security | Trivy (CVE scanning) |

## What this project does

**1. Infrastructure as Code**

The entire Azure infrastructure is provisioned via Terraform: AKS cluster, Azure Container Registry, remote state stored on Azure Blob Storage. A single `terraform apply` recreates the full environment.

**2. CI/CD Pipeline**

GitHub Actions triggers automatically on every push to `main`: Docker image build, vulnerability scanning with Trivy, push to ACR, and Kubernetes manifest update.

**3. GitOps with ArgoCD**

ArgoCD continuously watches the GitHub repository. As soon as it detects a change in `app/k8s/`, it automatically deploys to AKS with self-healing reconciliation.

**4. Full-stack Observability**

Prometheus collects cluster metrics, Grafana displays real-time dashboards, Loki centralizes logs from all pods via Promtail.

**5. Chaos Engineering**

Chaos Mesh simulates real failures: pod kill, network latency injection. Kubernetes self-heals automatically with zero human intervention.

## Screenshots

### Grafana — AKS Cluster Metrics
![Grafana Cluster Metrics](docs/screenshots/01-grafana-cluster-metrics.png)

### Grafana — Loki Live Logs
![Grafana Loki Logs](docs/screenshots/02-grafana-loki-logs.png)

### ArgoCD — Application Healthy
![ArgoCD Healthy](docs/screenshots/03-argocd-healthy.png)

### GitHub Actions — CI/CD Pipeline
![GitHub Actions Pipeline](docs/screenshots/04-github-actions-pipeline.png)

### Deployed Application
![App Custom Page](docs/screenshots/05-app-custom-page.png)

### Chaos Engineering — Pod Kill
![Chaos Pod Kill](docs/screenshots/06-chaos-pod-kill.png)

### Chaos Engineering — Network Latency
![Chaos Network Latency](docs/screenshots/07-chaos-network-latency.png)

## Getting Started

### Prerequisites

- Azure CLI
- Terraform >= 1.3
- kubectl
- Helm >= 3.0

### Deployment

```bash
# 1. Clone the repository
git clone https://github.com/YanisRamy/azure-gitops-platform.git
cd azure-gitops-platform

# 2. Provision the infrastructure
cd terraform
terraform init
terraform apply

# 3. Connect to the cluster
az aks get-credentials --resource-group rg-gitops-platform --name aks-gitops

# 4. Install ArgoCD
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# 5. Install the monitoring stack
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace

# 6. ArgoCD automatically deploys the application from GitHub
```

## Repository Structure

```
azure-gitops-platform/
├── terraform/          # Infrastructure as Code
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── providers.tf
│   └── backend.tf
├── app/                # Application and Dockerfile
│   ├── Dockerfile
│   ├── index.html
│   └── k8s/
│       ├── deployment.yaml
│       └── service.yaml
├── chaos/              # Chaos Engineering experiments
│   ├── pod-kill.yaml
│   └── network-latency.yaml
├── .github/
│   └── workflows/
│       └── ci-cd.yaml  # GitHub Actions pipeline
└── docs/
    └── screenshots/    # Project screenshots
```

## Author

**Yanis Ramy Ouald Daoud**

[LinkedIn](https://linkedin.com/in/YanisRamy) · [GitHub](https://github.com/YanisRamy)