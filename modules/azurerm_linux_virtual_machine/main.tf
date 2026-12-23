variable "vms" {
  description = "Map of Ubuntu Linux virtual machines to create."
  type = map(object({
    name                         = string
    resource_group_name          = string
    location                     = string
    size                         = optional(string, "Standard_B2s")
    virtual_network_name         = string
    subnet_name                  = string
    nic_name                     = optional(string)
    create_public_ip             = optional(bool, true)
    public_ip_name               = optional(string)
    admin_username               = string
    admin_password               = string
    os_disk_caching              = optional(string, "ReadWrite")
    os_disk_storage_account_type = optional(string, "Standard_LRS")
    os_disk_size_gb              = optional(number)
    source_image_reference = optional(object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
      }), {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    })
    tags = optional(map(string), {})
  }))
}

# Data block
data "azurerm_subnet" "subnet" {
  for_each = var.vms

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

# Resources
resource "azurerm_public_ip" "pip" {
  for_each = { for k, v in var.vms : k => v if v.create_public_ip }

  name                = coalesce(each.value.public_ip_name, "${each.value.name}-pip")
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = each.value.tags
}

resource "azurerm_network_interface" "nic" {
  for_each = var.vms

  name                = coalesce(each.value.nic_name, "${each.value.name}-nic")
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = each.value.create_public_ip ? azurerm_public_ip.pip[each.key].id : null
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.vms

  name                            = each.value.name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]

  os_disk {
    caching              = each.value.os_disk_caching
    storage_account_type = each.value.os_disk_storage_account_type
    disk_size_gb         = each.value.os_disk_size_gb
  }

  source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }

  tags = each.value.tags
}

# Outputs
output "vm_ids" {
  description = "Map of VM keys to their Azure resource IDs."
  value       = { for k, vm in azurerm_linux_virtual_machine.vm : k => vm.id }
}

output "vm_names" {
  description = "Map of VM keys to their names."
  value       = { for k, vm in azurerm_linux_virtual_machine.vm : k => vm.name }
}

output "private_ip_addresses" {
  description = "Map of VM keys to their private IP addresses."
  value       = { for k, vm in azurerm_linux_virtual_machine.vm : k => vm.private_ip_address }
}

output "public_ip_addresses" {
  description = "Map of VM keys to their public IP addresses (when created)."
  value       = { for k, pip in azurerm_public_ip.pip : k => pip.ip_address }
}

output "nic_ids" {
  description = "Map of VM keys to their network interface IDs."
  value       = { for k, nic in azurerm_network_interface.nic : k => nic.id }
}
