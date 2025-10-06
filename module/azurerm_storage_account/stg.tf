# variable "rg_names" {
#   description = "Map of resource group names keyed by RG identifier"
#   type        = map(string)
# }

# variable "rg_locations" {
#   description = "Map of resource group locations keyed by RG identifier"
#   type        = map(string)
# }

# variable "storage_config" {
#   description = "Storage account settings per RG"
#   type = map(object({
#     account_tier             = string
#     account_replication_type = string
#   }))
# }

# resource "azurerm_storage_account" "sa" {
#   for_each = var.rg_names

#   # Storage account name must be globally unique (lowercase, <=24 chars, no special chars)
#   name                     = lower("st${each.key}01")

#   # Resource group data comes from RG module outputs
#   resource_group_name      = each.value
#   location                 = var.rg_locations[each.key]

#   # Other required arguments come from storage_config
#   account_tier             = var.storage_config[each.key].account_tier
#   account_replication_type = var.storage_config[each.key].account_replication_type
# }

# output "storage_account_names" {
#   value = { for k, sa in azurerm_storage_account.sa : k => sa.name }
# }

variable "rg_names" {
  type = map(string)
}
variable "rg_locations" {
  type = map(string)
}

variable "stg_config" {
  description= "Remaining values of storag account"
  type = map(object({
    account_replication_type=string
    account_tier=string
  }))
}

resource "azurerm_storage_account" "stg"{
    for_each = var.rg_names

    name = lower("st${each.key}00")
    location= var.rg_locations[each.key]
  resource_group_name = var.rg_names[each.key]
  account_tier = var.stg_config[each.key].account_tier
  account_replication_type = var.stg_config[each.key].account_replication_type 
}

