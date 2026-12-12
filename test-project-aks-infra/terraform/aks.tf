resource "azurerm_kubernetes_cluster" "k8s" {
  name                = var.aks_name
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  dns_prefix          = var.aks_dns_prefix
  kubernetes_version  = var.aks_k8s_version
  node_resource_group  = var.node_resource_group_name

  azure_active_directory_role_based_access_control {
    managed = true
    tenant_id = var.tenant_id
    admin_group_object_ids = [var.admin_group_id]
  }

  identity {
    type = "SystemAssiged"
  }

  default_node_pool {
    name       = "default"
    vm_size    = var.aks_agent_type
    os_disk_size_gb = 30
    orchestrator_version = var.var.aks_k8s_version
    type = "VirtualMachineScaleSets"
    vnet_subnet_id = azurerm_Subnet.aks.id
    enable_auto_scaling = true
    min_count = var.aks_agent_min_count
    max_count = var.aks_agent_max_count
    max_pods = 50
  }

  network_profile {
    network_plugin = "azure"
    network_policy = "calico"
    service_cidr = var.aks_service_cidr
    dns_service_ip = var.aks_dns_service_ip
    load_balancer_sku = "standard"
  }

  azure_policy_enabled = true

  oms_agent {
    log_analytics_workspace_id = azurerm_log_analytics_workspace.platform.id
  }
  
  http_application_routing_enabled = false

  depends_on = [
    azurerm_subnet.aks,
    azurerm_log_analytics_workspace.platform
  ]

  tags = {
    Environment = "Production"
  }
 #tags = merge (var.tags, tomap({ "role" = "aks" }))

  lifecycle {
    ignore_changes = [tags]
}

output "cluster_name" {
  value     = azurerm_kubernetes_cluster.k8s.name
}

output "cluster_resource_id" {
  value = azurerm_kubernetes_cluster.k8s.id
}

output "node_resource_group" {
  value = azurerm_kubernetes_cluster.k8s.node_resource_group
}
