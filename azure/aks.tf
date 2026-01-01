resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.cluster_name
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.kubernetes_version
  sku_tier            = "Standard"

  oidc_issuer_enabled              = true
  workload_identity_enabled        = true
  role_based_access_control_enabled = true

  api_server_access_profile {
    authorized_ip_ranges = var.api_server_authorized_ip_ranges
  }

  default_node_pool {
    name                  = "system"
    vm_size               = var.system_node_vm_size
    vnet_subnet_id        = azurerm_subnet.aks.id
    enable_auto_scaling   = true
    min_count             = var.system_node_min_size
    max_count             = var.system_node_max_size
    only_critical_addons_enabled = true
    orchestrator_version  = var.kubernetes_version
    type                  = "VirtualMachineScaleSets"
    os_sku                = "AzureLinux"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
    outbound_type     = "loadBalancer"
  }

  auto_scaler_profile {
    balance_similar_node_groups  = true
    expander                     = "priority"
    max_graceful_termination_sec = 600
    scale_down_delay_after_add   = "10m"
    scan_interval                = "10s"
  }

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

resource "azurerm_kubernetes_cluster_node_pool" "spot" {
  name                  = "spotnp"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id
  vm_size               = var.spot_vm_size
  orchestrator_version  = var.kubernetes_version
  mode                  = "User"
  os_sku                = "AzureLinux"

  enable_auto_scaling = true
  min_count           = var.spot_min_size
  max_count           = var.spot_max_size

  priority        = "Spot"
  eviction_policy = "Delete"
  spot_max_price  = -1

  vnet_subnet_id = azurerm_subnet.aks.id
  node_labels = {
    "kubernetes.azure.com/scalesetpriority" = "spot"
    "workload-type"                          = "spot"
  }
  node_taints = ["workload-type=spot:NoSchedule"]

  tags = var.tags
}
