output "resource_group_ids" {
  description = "Created resource group IDs."
  value       = module.rg.resource_group_ids
}

output "vnet_ids" {
  description = "Created virtual network IDs."
  value       = module.vnet.vnet_ids
}

output "subnet_ids" {
  description = "Created subnet IDs."
  value       = module.subnet.subnet_ids
}

output "vm_ids" {
  description = "Created VM IDs."
  value       = module.vm.vm_ids
}

output "vm_private_ips" {
  description = "Private IP addresses of created VMs."
  value       = module.vm.private_ip_addresses
}

output "vm_public_ips" {
  description = "Public IP addresses of created VMs."
  value       = module.vm.public_ip_addresses
}
