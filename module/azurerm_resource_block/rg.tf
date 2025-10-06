resource "azurerm_resource_group" "rg" {
  for_each = var.rg
  name=each.value.name
  location = each.value.location
}

variable "rg" {}

output "rgnames" {
  value = { for k, rg in azurerm_resource_group.rg : k => rg.name}
}

output "rglocations" {
  value = { for k, rg in azurerm_resource_group.rg : k => rg.location}
}

# output "rg_names" {
#   value = { for k, rg in azurerm_resource_group.rg : k => rg.name }
# }