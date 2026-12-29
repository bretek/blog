terraform {
  required_version = "1.15.3"
  backend "http" {}

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.14.0"
    }
  }
}
