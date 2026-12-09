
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


resource "azurerm_resource_group" "nettverk" {
  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.common_tags
}

module "network" {
  #   git::https://github.com/<org>/<repo>.git   repoet som klones
  #   //modules/network                          mappa i repoet
  #   ?ref=network-v1.2.0                        taggen
  source = "git::https://github.com/sveinungtyssedal/modul12.git//Modul12/modules/network?ref=network-v1.3.1"
  #source              = "../modules/network"
  name_prefix         = local.name_prefix
  location            = var.location
  resource_group_name = azurerm_resource_group.nettverk.name
  tags                = local.common_tags
  service_endpoints   = ["Microsoft.Storage"]
}

