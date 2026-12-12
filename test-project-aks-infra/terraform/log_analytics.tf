resource "azurerm_log_analytics_workspace" "platform" {
  name = var.log_analytics_name
  location = var.location
  resource_group_name = azurerm_resource_group.aks.name
  sku = var.log_analytics_sku
  retention_in_days = var.log_analytics_retention

  tags = merge(var.tags, tomap({ "role" = "log_analytics"} ))
  lifecycle {
    ignore_changes = [tags,]
  }
}

resource "azurerm_log_analytics_solution" "platform" {
// Unable to alter Solution name (it matches the plan.product type below)
  solution_name = "ContainerInsights"
  location = var.location
  resource_group_name = azurerm_resource_group.aks.name
  workspace_resource_id = azurerm_log_analytics_workspace.platform.id
  workspace_name = azurerm_log_analytics_workspace.platform.name

  plan {
    publisher = "Microsoft"
    product = "OMSGallery/ContainerInsights"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.platform.workspace_id

output "log_analytics_workspace_resource_id {
  value = azurerm_log_analytics_workspace.platform.id

output "log_analytics_workspace_key {
  value = azurerm_log_analytics_workspace.platform.primary_shared_key
  sensitive = true
}
