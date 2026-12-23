output "vnet_ids" {
  description = "Map of virtual network keys to their Azure resource IDs."
  value       = { for k, vnet in azurerm_virtual_network.vnet : k => vnet.id }
}

output "vnet_names" {
  description = "Map of virtual network keys to their names."
  value       = { for k, vnet in azurerm_virtual_network.vnet : k => vnet.name }
}
