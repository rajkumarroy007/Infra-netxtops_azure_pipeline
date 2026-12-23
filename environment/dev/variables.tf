variable "rg_names" {
  description = "Map of resource groups to create."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "vnet" {
  description = "Map of virtual networks to create."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = optional(list(string))
    tags                = optional(map(string), {})
  }))
}

variable "subnet" {
  description = "Map of subnets to create."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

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
