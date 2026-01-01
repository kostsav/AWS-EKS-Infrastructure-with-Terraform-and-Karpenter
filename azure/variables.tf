variable "resource_group_name" {
  type        = string
  description = "Name of the resource group for AKS resources"
  default     = "aks-preprod-rg"
}

variable "location" {
  type        = string
  description = "Azure region for AKS deployment"
  default     = "uksouth"
}

variable "cluster_name" {
  type        = string
  description = "AKS cluster name"
  default     = "preprod-aks"
}

variable "dns_prefix" {
  type        = string
  description = "DNS prefix used for the public FQDN"
  default     = "preprod-aks"
}

variable "kubernetes_version" {
  type        = string
  description = "AKS Kubernetes version (set to null to use the default supported version)"
  default     = null
}

variable "vnet_cidr" {
  type        = string
  description = "Virtual network CIDR"
  default     = "10.10.0.0/16"
}

variable "aks_subnet_cidr" {
  type        = string
  description = "Subnet CIDR used by AKS node pools"
  default     = "10.10.0.0/20"
}

variable "api_server_authorized_ip_ranges" {
  type        = list(string)
  description = "CIDR blocks allowed to reach the API server"
  default     = []
}

variable "system_node_vm_size" {
  type        = string
  description = "VM size for the system node pool"
  default     = "Standard_D4as_v5"
}

variable "system_node_min_size" {
  type        = number
  description = "Minimum node count for the system node pool"
  default     = 2
}

variable "system_node_max_size" {
  type        = number
  description = "Maximum node count for the system node pool"
  default     = 5
}

variable "spot_vm_size" {
  type        = string
  description = "VM size for the spot (burstable) node pool"
  default     = "Standard_D4as_v5"
}

variable "spot_min_size" {
  type        = number
  description = "Minimum node count for the spot node pool"
  default     = 0
}

variable "spot_max_size" {
  type        = number
  description = "Maximum node count for the spot node pool"
  default     = 10
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to all Azure resources"
  default = {
    Environment = "preprod"
  }
}
