module "resource_group" {
  source = "../../modules/resource_group"
  rg_map = var.rg_details
}
module "storage_account" {
depends_on = [ module.resource_group ]
source = "../../modules/storage_account"
st_map = var.storage_details
}
module "virtual_networks" {
  depends_on = [module.resource_group]
  source     = "../../modules/vnet"
  vnet_map   = var.vnet_details
}

module "subnets" {
  depends_on = [module.virtual_networks, module.resource_group]
  source     = "../../modules/subnet"
  subnet_map = var.subnet_details
}

module "virtual_machines" {
  depends_on = [ module.resource_group, module.subnets ]
  source = "../../modules/Virtual Machine"
  vms = var.vms
}

module "key_vault" {
  depends_on = [ module.resource_group ]
  source = "../../modules/Key_vault"
  key_vaults = var.key_vaults
}

module "bastion" {
  depends_on = [ module.resource_group, module.subnets ]
  source = "../../modules/Bastion"
  bastions = var.bastions
}

module "sql_server" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_sql_server"
  sql_server = var.sql_db_server
}

module "sql_db" {
  depends_on = [ module.sql_server ]
  source = "../../modules/azurerm_sql_database"
  sql_db = var.sql_db
}