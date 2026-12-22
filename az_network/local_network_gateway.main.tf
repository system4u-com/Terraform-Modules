resource "azurerm_local_network_gateway" "local_network_gateways" {
  for_each = var.local_network_gateways

  name                = coalesce(each.value.name, each.key)
  location            = coalesce(each.value.location, each.value.resource_group.location) // Use the location from the resource group if not specified
  resource_group_name = each.value.resource_group.name
  gateway_address     = each.value.gateway_address
  address_space       = each.value.address_space
}

