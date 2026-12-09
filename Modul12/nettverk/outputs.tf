# =============================================================================
#  modules/network/outputs.tf  –  KONTRAKTEN UT
# -----------------------------------------------------------------------------
#  Uendret fra øving 8. NSG-en er ny i v1.2.0, men ingen konsument har bedt om
#  ID-en til den, så den har ingen output. Å legge til en senere brekker
#  ingen.
# =============================================================================

output "azurerm_virtual_network" {
  description = "Virituelt nettverk."
  value       = module.network.azurerm_virtual_network
}

output "subnet_id" {
  description = "ID til subnettet."
  value       = module.network.subnet_id
}

output "subnet_name" {
  description = "Navnet på subnettet."
  value       = module.network.subnet_name
}

output "vnet_id" {
  description = "ID til det virtuelle nettverket."
  value       = module.network.vnet_id
}

output "vnet_name" {
  description = "Navnet på det virtuelle nettverket."
  value       = module.network.vnet_name
}


output "nsg_id" {
  description = "ID til Network Security Group"
  value       = module.network.nsg_id

}

