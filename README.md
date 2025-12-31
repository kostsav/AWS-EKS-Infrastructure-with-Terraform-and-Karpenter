# EKS + Karpenter Terraform

This repo provisions an AWS EKS cluster (private nodes) with a baseline managed node group plus Karpenter for autoscaling.

## Prerequisites
- Terraform installed
- AWS CLI installed and authenticated (`aws sts get-caller-identity`)
- kubectl installed
- Access to the AWS account/role used for provisioning

## Quick Start (Terraform)
1) Configure variables

2) Initialize and apply
```bash
terraform init
terraform apply
```
## Connect kubectl to the cluster
```bash
aws eks update-kubeconfig \
  --region <AWS_REGION> \
  --name <EKS_CLUSTER_NAME>
```

## Verify access:
```bash
kubectl get nodes
```

## Running workloads on specific CPU architectures

The cluster supports both:

- **amd64 (x86_64)** nodes
- **arm64 (AWS Graviton)** nodes
## Running workloads on specific CPU architectures

The cluster supports both:

- **amd64 (x86_64)** nodes
- **arm64 (AWS Graviton)** nodes

To control where a workload runs, use `nodeSelector`.

---

### Example: Run a workload on Graviton (ARM64)

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: demo-arm64
spec:
  replicas: 1
  selector:
    matchLabels:
      app: demo-arm64
  template:
    metadata:
      labels:
        app: demo-arm64
    spec:
      nodeSelector:
        kubernetes.io/arch: arm64
      containers:
      - name: nginx
        image: nginx:stable
        resources:
          requests:
            cpu: "250m"
            memory: "256Mi"
```

Apply the deployment:
```bash
kubectl apply -f demo-arm64.yaml

kubectl get pods -l app=demo-arm64 -o wide
```

### Example: Run a workload on x86 (amd64)

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: demo-amd64
spec:
  replicas: 1
  selector:
    matchLabels:
      app: demo-amd64
  template:
    metadata:
      labels:
        app: demo-amd64
    spec:
      nodeSelector:
        kubernetes.io/arch: amd64
      containers:
      - name: nginx
        image: nginx:stable
        resources:
          requests:
            cpu: "250m"
            memory: "256Mi"
```

Apply the deployment:
```bash
kubectl apply -f demo-amd64.yaml

kubectl get pods -l app=demo-amd64 -o wide
```

## Cleanup
```bash
kubectl delete deploy demo-arm64 demo-amd64

terraform destroy
```
