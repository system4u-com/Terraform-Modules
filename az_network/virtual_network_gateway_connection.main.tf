resource "azurerm_virtual_network_gateway_connection" "virtual_network_gateway_connections" {
  for_each = var.virtual_network_gateway_connections

  name                = coalesce(each.value.name, each.key)
  location            = coalesce(each.value.location, each.value.resource_group.location) // Use the location from the resource group if not specified
  resource_group_name = each.value.resource_group.name
  tags                = merge(var.default_tags, each.value.tags)

  type                         = each.value.type
  virtual_network_gateway_id   = each.value.virtual_network_gateway_id
  express_route_circuit_id     = each.value.express_route_circuit_id
  local_network_gateway_id     = each.value.local_network_gateway_id
  connection_protocol          = each.value.connection_protocol
  dpd_timeout_seconds          = each.value.dpd_timeout_seconds
  express_route_gateway_bypass = each.value.express_route_gateway_bypass
  dynamic "ipsec_policy" {
    for_each = each.value.ipsec_policies
    content {
      dh_group         = ipsec_policy.value.dh_group
      ike_encryption   = ipsec_policy.value.ike_encryption
      ike_integrity    = ipsec_policy.value.ike_integrity
      ipsec_encryption = ipsec_policy.value.ipsec_encryption
      ipsec_integrity  = ipsec_policy.value.ipsec_integrity
      pfs_group        = ipsec_policy.value.pfs_group
      sa_lifetime      = ipsec_policy.value.sa_lifetime
    }
  }
}

