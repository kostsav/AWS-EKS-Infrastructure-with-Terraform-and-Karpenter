# AKS + Autoscaling Terraform

This folder provisions an Azure Kubernetes Service (AKS) cluster with:

- A system node pool with autoscaling
- A spot-backed user node pool for cost-efficient workloads
- Azure CNI networking inside a delegated subnet
- OIDC and workload identity enabled for modern authentication

## Prerequisites
- Terraform >= 1.6
- Azure CLI authenticated to the target subscription (`az login`)
- Storage account + container for Terraform state (update `backend "azurerm"` in `providers.tf`)

## Quick Start
1. Configure variables in `terraform.tfvars` or via `-var` flags.

2. Initialize and apply:

```bash
cd azure
terraform init
terraform apply
```

3. Connect kubectl to the cluster:

```bash
az aks get-credentials --resource-group <RESOURCE_GROUP> --name <CLUSTER_NAME>
kubectl get nodes
```

## Spot node pool notes
- The spot pool (`spotnp`) is tainted with `workload-type=spot:NoSchedule` and labeled accordingly.
- Use a `tolerations` + `nodeSelector` or `nodeAffinity` in workloads to schedule pods on spot nodes.

## Cleanup
```bash
terraform destroy
```
