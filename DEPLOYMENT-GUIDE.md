# 🚀 Kubernetes Master Helm Tool - Deployment Guide

## Quick Start - Copy & Paste Ready!

### 1. Clone and Deploy (Basic Web App)
```bash
# Clone the repository
git clone <repository-url>
cd kubernetes-master-helm-tool

# Deploy with default settings (nginx web server)
helm install my-app . --namespace my-app --create-namespace

# Check deployment
kubectl get all -n my-app
```

### 2. Deploy Your Own Application
```bash
# Replace with your application image
helm install my-app . \
  --set app.image.repository=your-company/your-app \
  --set app.image.tag=v1.0.0 \
  --set workload.replicas=3 \
  --namespace my-app --create-namespa