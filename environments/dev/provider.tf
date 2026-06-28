terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "pipeline-rg"
    storage_account_name = "devstgtfstatebackend"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}

provider "azurerm" {
  # Configuration options

  subscription_id = "52f0f4a2-193e-422a-86db-092d03768c16"
   features {
    // resource_group {
    //   prevent_deletion_if_contains_resources = false
    // }
  }
}