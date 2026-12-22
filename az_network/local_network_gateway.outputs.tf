output "local_network_gateways" {
  value = {
    for k, value in azurerm_local_network_gateway.local_network_gateways : k => {
      id                  = value.id
      name                = value.name
      resource_group_name = value.resource_group_name
      gateway_address     = value.gateway_address
      address_space       = value.address_space
    }
  }
}

