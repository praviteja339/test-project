resource "azurerm_application_insights" "platform" {
  location = var.location
  resource_group_name = azurerm_resource_group.aks.name
  application_type = var.ai_app_type
  retention_in_days = 90
  workspace_id = azurerm_loganalytics_workspace.platform.id
  tags = merge(var.tags, tomap({ "role" = "app_insights"} )}
  lifecycle {
   prevent_destroy = tre
   ignore_changes = [tags,]
  }
}
