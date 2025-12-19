resource "azurerm_kubernetes_cluster" "example" {
  name                = "example-aks1"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  dns_prefix          = "exampleaks1"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_D2_v2"
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Environment = "Production"
  }
}

output "client_certificate" {
  value     = azurerm_kubernetes_cluster.example.kube_config[0].client_certificate
  sensitive = true
}

output "kube_config" {
  value = azurerm_kubernetes_cluster.example.kube_config_raw

  sensitive = true
}

# module "aks" {
#   source = "./modules/aks"

#   for_each = var.clusters

#   name                = each.value.name
#   location            = each.value.location
#   resource_group_name = each.value.resource_group_name
#   dns_prefix          = each.value.dns_prefix
#   default_node_pool   = each.value.default_node_pool
#   identity_type       = lookup(each.value, "identity_type", "")
#   kubernetes_version  = lookup(each.value, "kubernetes_version", null)
#   tags                = lookup(each.value, "tags", {})
# }