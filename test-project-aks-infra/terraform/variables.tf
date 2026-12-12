variable "tags" {
  type = map{string)
  default = {}
}

variable "env" {}
variable "location" {}
variable "country" {}
variable "region" {}
variable "subscription_id" {}
variable "service_pricipal_id" {}
variable "service_principal_secret" {}
variable "tenant_id" {}
variable "resource_group_name" {}
variable "node_resource_group_name" {}

variable "aks_vnet_name" {}
variable "aks_vnet_cidr" {}
variable "aks_subnet_name" {}
variable "aks_subnet_cidr" {}
variable "aks_network_security_group_name" {}
variable "aks_to_peer_name" {}
variable "peer_to_aks_name" {}
variable "aks_peer_rg_name" {}
variable "aks_load_balancer_ip" {}
  
variable "aks_name" {}
variable "aks_agent_min_count" {}
variable "aks_agent_max_count" {}
variable "aks_agent_type" {}
variable "aks_dns_prefix" {}
variable "aks_k8s_version" {}
variable "aks_docker_bridge_cidr" {}
variable "aks_dns_service_ip" {}
variable "aks_service_cidr" {}
variable "admin_group_id" {}

variable "storage_account_type" {}
variable "storage_account_tier" {}
variable "storage_account_replication_type" {}
variable "azure_storage_container_name" {}
variable "azure_storage_reports_container_name" {}
variable "file_share_capacity" {}
variable "file_share_name" {}

variable "app_insights_name" {}

variable "log_analytics_name" {}
variable "log_analytics_sku" {}
variable "log_analytics_retention" {}

variable "nginx_repository" {}
variable "ingress_chart" {}
variable "ingress_namespace" {}
variable "nginx_replica_count" {}
variable "aks_load_balancer_name" {}
  
