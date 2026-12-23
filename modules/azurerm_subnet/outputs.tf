output "subnet_ids" {
  description = "Map of subnet keys to their Azure resource IDs."
  value       = { for k, subnet in azurerm_subnet.subnet : k => subnet.id }
}

output "subnet_names" {
  description = "Map of subnet keys to their names."
  value       = { for k, subnet in azurerm_subnet.subnet : k => subnet.name }
}
