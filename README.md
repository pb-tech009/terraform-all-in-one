# Kubernetes Master Helm Tool

A comprehensive, production-ready Helm chart that provides a plug-and-play solution for deploying applications on Kubernetes clusters. This tool covers **ALL** essential Kubernetes concepts and can scale from small applications to enterprise-level systems like social media platforms, gaming applications, and AI/ML workloads.

## 🚀 Features

### Core Kubernetes Concepts Covered
- ✅ **All Workload Types**: Deployments, StatefulSets, DaemonSets, Jobs, CronJobs
- ✅ **Complete Networking**: Services, Ingress, Network Policies, Service Mesh ready
- ✅ **Storage Management**: PVCs, ConfigMaps, Secrets (with base64 encoding)
- ✅ **Security & RBAC**: ServiceAccounts, Roles, Pod Security Standards
- ✅ **Autoscaling**: HPA, VPA with custom metrics support
- ✅ **Health Monitoring**: Liveness, Readiness, Startup probes
- ✅ **Observability**: Prometheus, Grafana, logging, distributed tracing
- ✅ **Cloud-Native**: AWS EKS, Azure AKS, Google GKE support
- ✅ **Advanced Features**: Operators, CRDs, debugging tools

### Industry-Standard & Production-Ready
- 🏗️ **Modular Architecture**: Enable/disable components as needed
- 🛡️ **Security by Default**: Built-in security best practices
- 📊 **Enterprise Scale**: Supports thousands of pods
- 🔧 **Plug-and-Play**: Copy-paste deployment for any project
- ☁️ **Multi-Cloud**: Works across all major cloud providers
- 🧪 **Comprehensive Testing**: Property-based testing with 34+ correctness properties

## 📦 Quick Start

### 1. Basic Deployment (Web Application)
```bash
# Clone or download the chart
git clone <repository-url>
cd kubernetes-master-helm-tool

# Deploy with default values (nginx web server)
helm install my-app . --namespace my-namespace --create-namespace
```

### 2. Custom Application Deployment
```bash
# Deploy your own application
helm install my-app . \
  --set app.image.repository=your-app \
  --set app.image.tag=v1.0.0 \
  --set workload.replicas=3 \
  --set networking.ingress.enabled=true \
  --set networking.ingress.hosts[0].host=your-app.example.com
```

### 3. Enterprise-Scale Deployment
```bash
# Deploy with full enterprise features
helm install enterprise-app . -f examples/enterprise-values.yaml
```

## 🔧 Configuration

### Workload Types
Switch between different Kubernetes workload types:

```yaml
workload:
  type: deployment  # deployment, statefulset, daemonset, job, cronjob
  replicas: 3
```

### Networking
Configure services and ingress:

```yaml
networking:
  service:
    enabled: true
    type: LoadBalancer
  ingress:
    enabled: true
    className: nginx
    hosts:
      - host: my-app.example.com
        paths:
          - path: /
            pathType: Prefix
```

### Storage & Persistence
Add persistent storage:

```yaml
storage:
  persistence:
    enabled: true
    size: 10Gi
    storageClass: gp3  # Cloud provider specific
  configMaps:
    - name: app-config
      data:
        config.yaml: |
          database:
            host: postgres
            port: 5432
  secrets:
    - name: app-secrets
      data:
        password: cGFzc3dvcmQ=  # base64 encoded
```

### Security & RBAC
Enable security features:

```yaml
security:
  rbac:
    create: true
  serviceAccount:
    create: true
  podSecurityStandards:
    enforce: restricted
  securityContext:
    runAsNonRoot: true
    readOnlyRootFilesystem: true
```

### Autoscaling
Configure automatic scaling:

```yaml
autoscaling:
  hpa:
    enabled: true
    minReplicas: 2
    maxReplicas: 10
    metrics:
      - type: Resource
        resource:
          name: cpu
          target:
            type: Utilization
            averageUtilization: 70
```

### Monitoring & Observability
Enable monitoring stack:

```yaml
monitoring:
  prometheus:
    enabled: true
    serviceMonitor:
      enabled: true
  grafana:
    enabled: true
    dashboards:
      - kubernetes-overview
      - application-metrics
  logging:
    enabled: true
    level: info
```

## 🌐 Cloud Provider Support

### AWS EKS
```yaml
global:
  cloudProvider: aws
  region: us-west-2

cloudProvider:
  aws:
    loadBalancerController:
      enabled: true
    spotInstances:
      enabled: true
```

### Azure AKS
```yaml
global:
  cloudProvider: azure
  region: eastus

cloudProvider:
  azure:
    loadBalancer:
      enabled: true
    workloadIdentity:
      enabled: true
```

### Google GKE
```yaml
global:
  cloudProvider: gcp
  region: us-central1

cloudProvider:
  gcp:
    loadBalancer:
      enabled: true
    workloadIdentity:
      enabled: true
```

## 📋 Examples

### Simple Web Application
```yaml
# values-web-app.yaml
app:
  name: my-web-app
  image:
    repository: nginx
    tag: "1.21"

workload:
  type: deployment
  replicas: 3

networking:
  service:
    enabled: true
    type: ClusterIP
  ingress:
    enabled: true
    hosts:
      - host: web-app.example.com
        paths:
          - path: /
            pathType: Prefix
```

### Stateful Database
```yaml
# values-database.yaml
app:
  name: my-database
  image:
    repository: postgres
    tag: "13"

workload:
  type: statefulset
  replicas: 1

storage:
  persistence:
    enabled: true
    size: 50Gi
    storageClass: gp3

security:
  podSecurityContext:
    runAsUser: 999
    fsGroup: 999
```

### Microservice with Full Observability
```yaml
# values-microservice.yaml
app:
  name: user-service
  image:
    repository: my-company/user-service
    tag: "v2.1.0"

workload:
  type: deployment
  replicas: 5

autoscaling:
  hpa:
    enabled: true
    minReplicas: 3
    maxReplicas: 20

monitoring:
  prometheus:
    enabled: true
    serviceMonitor:
      enabled: true
  tracing:
    enabled: true
    jaeger:
      enabled: true

security:
  rbac:
    create: true
  podSecurityStandards:
    enforce: restricted
```

### Batch Processing Job
```yaml
# values-batch-job.yaml
app:
  name: data-processor
  image:
    repository: my-company/data-processor
    tag: "latest"

workload:
  type: job
  job:
    completions: 1
    parallelism: 4
    backoffLimit: 3
    ttlSecondsAfterFinished: 3600

resources:
  requests:
    cpu: 2
    memory: 4Gi
  limits:
    cpu: 4
    memory: 8Gi
```

## 🔍 Debugging & Troubleshooting

### Enable Debug Mode
```yaml
debugging:
  enabled: true
  verboseLogging: true
  debugContainers:
    enabled: true
```

### Common Commands
```bash
# Check deployment status
kubectl get all -l app.kubernetes.io/instance=my-app

# View logs
kubectl logs -l app.kubernetes.io/instance=my-app -f

# Debug pod issues
kubectl describe pod -l app.kubernetes.io/instance=my-app

# Check resource usage
kubectl top pods -l app.kubernetes.io/instance=my-app
```

## 🧪 Testing

The chart includes comprehensive testing:

```bash
# Validate templates
helm template my-app . --debug

# Run Helm tests
helm test my-app

# Validate with different values
helm template my-app . -f examples/enterprise-values.yaml --debug
```

## 📚 Advanced Usage

### Custom Resource Definitions
```yaml
advanced:
  crds:
    enabled: true
  operators:
    enabled: true
```

### Service Mesh Integration
```yaml
advanced:
  serviceMesh:
    enabled: true
    istio:
      enabled: true
      sidecarInjection: true
```

### Pod Disruption Budget
```yaml
advanced:
  podDisruptionBudget:
    enabled: true
    minAvailable: 2
```

## 🤝 Contributing

This is a comprehensive Kubernetes master tool designed to be industry-standard and production-ready. Contributions are welcome!

## 📄 License

Apache 2.0 License

## 🆘 Support

For issues and questions:
1. Check the troubleshooting guide in `docs/troubleshooting.md`
2. Review the examples in `examples/`
3. Open an issue with detailed information

---

**Built for the Kubernetes community - from small startups to enterprise-scale deployments like ChatGPT, Instagram, and beyond!** 🚀