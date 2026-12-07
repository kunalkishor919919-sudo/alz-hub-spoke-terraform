terraform {
  required_version = ">= 1.9.0"
}

resource "azurerm_resource_group" "this" {
  name     = "rg-alz-identity-spoke-${var.environment}"
  location = var.location
  tags     = var.tags
}