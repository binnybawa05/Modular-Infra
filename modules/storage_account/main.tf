resource "azurerm_storage_account" "dev-storage" {
    for_each = var.st_map
    name = each.key
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    account_tier = each.value.account_tier
    account_replication_type = each.value.account_replication_type
}