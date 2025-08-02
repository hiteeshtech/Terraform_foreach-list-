resource "azurerm_resource_group" "rg" {
  for_each  = toset(var.rg_name)
  name     = each.key
  location = "East US"

}