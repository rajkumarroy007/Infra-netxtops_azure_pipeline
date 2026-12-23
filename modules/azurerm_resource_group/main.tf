resource "azurerm_resource_group" "rg_names" {
  for_each = var.rg_names

  name     = each.value.name
  location = each.value.location
  tags     = each.value.tags
}
