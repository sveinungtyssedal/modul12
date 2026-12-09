
terraform {
  required_version = ">= 1.16.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.4"
    }
  }

  # Tom med vilje. Verdiene kommer fra backend.hcl, og key settes per miljø:
  #   terraform init -backend-config=backend.hcl -backend-config="key=modul8/dev/network.tfstate"
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}


resource "azurerm_resource_group" "lagring" {
  name     = "${local.name_prefix}-lagring-rg"
  location = var.location
  tags     = local.common_tags
}


resource "azurerm_storage_account" "this" {
  name                = lower(replace("${var.kortnavn}${var.project}sa", "-", ""))
  resource_group_name = azurerm_resource_group.lagring.name
  location            = var.location

  account_tier             = var.account_tier
  account_replication_type = "LRS"

  https_traffic_only_enabled      = true
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false

  tags = local.common_tags
}

resource "azurerm_storage_container" "bestillinger" {
  name                  = "bestillinger"
  storage_account_id    = azurerm_storage_account.this.id
  container_access_type = "private"

}


data "terraform_remote_state" "network" {
  backend = "azurerm"

  config = {
    resource_group_name  = "rg-demo-backend-042"
    storage_account_name = "stdemo042"
    container_name       = "tfstate"
    key                  = "modul12/${trimprefix(var.project, "iac-")}/nettverk.tfstate"
  }
}
