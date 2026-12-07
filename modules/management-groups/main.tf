terraform {
  required_version = ">= 1.9.0"
}

resource "azurerm_resource_group" "this" {
  name     = "rg-alz-management-groups-${var.environment}"
  location = var.location
  tags     = var.tags
}