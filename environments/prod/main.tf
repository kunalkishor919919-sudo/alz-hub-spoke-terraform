terraform {
  required_version = ">= 1.9.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "connectivity_hub" {
  source      = "../../modules/connectivity-hub"
  environment = var.environment
  location    = var.location
  tags        = var.tags
}

module "workload_lz" {
  source      = "../../modules/workload-lz"
  environment = var.environment
  location    = var.location
  tags        = var.tags
}