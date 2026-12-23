module "rg" {
  source   = "../../modules/azurerm_resource_group"
  rg_names = var.rg_names
}

module "vnet" {
  source     = "../../modules/azurerm_virtual_network"
  vnet       = var.vnet
  depends_on = [module.rg]
}

module "subnet" {
  source     = "../../modules/azurerm_subnet"
  subnet     = var.subnet
  depends_on = [module.vnet]
}

module "vm" {
  source     = "../../modules/azurerm_linux_virtual_machine"
  vms        = var.vms
  depends_on = [module.subnet]
}
