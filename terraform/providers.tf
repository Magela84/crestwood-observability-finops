terraform {
  required_version = ">= 1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-tfstate-crestwood"
    storage_account_name = "sttfstatecrestwood"
    container_name       = "tfstate"
    key                  = "crestwood.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
