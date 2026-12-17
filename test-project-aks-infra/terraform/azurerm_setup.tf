terraform {
  required_version = ">1.0.0 < 2.0.0"

  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = ">=3.89.0, < .0.0"
    }
    kubernetes = {
        source = "hashicorp/kubernetes"
        version = ">= 2.30.0"
        }
    helm = {
      source = "hashicorp/helm"
      version = "~> 2.17"
    }
 }

 backend "azurerm" {}
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  client_id = var.service_principal_id
  client_secret = var.service_principal_secret
  skip_provider_registration = true
}
