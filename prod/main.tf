module "resourceblock" {
  source = "../module/azurerm_resource_block"
  rg=var.rg
}

module "storageaccount" {
  source = "../module/azurerm_storage_account"
  rg_names = module.resourceblock.rgnames
  rg_locations= module.resourceblock.rglocations
  stg_config=var.stg_config
}

module "virtualnetwork" {
  source = "../module/azurerm_virtual_network"
}