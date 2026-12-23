output "resource_group_ids" {
  description = "Map of resource group keys to their Azure resource IDs."
  value       = { for k, rg in azurerm_resource_group.rg_names : k => rg.id }
}

output "resource_group_names" {
  description = "Map of resource group keys to their names."
  value       = { for k, rg in azurerm_resource_group.rg_names : k => rg.name }
}
