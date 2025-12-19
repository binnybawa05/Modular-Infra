# resource "azurerm_network_security_group" "example" {
#  name                = "test-nsg"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name
# }

resource "azurerm_virtual_network" "virtual_networks" {
  for_each = var.vnet_map
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
  
  # dynamic "subnet" {
  #   for_each = each.value.subnets
  #   content {
  #     name             = subnet.value.name
  #     address_prefixes = subnet.value.address_prefixes
  #   }
  # }
}
