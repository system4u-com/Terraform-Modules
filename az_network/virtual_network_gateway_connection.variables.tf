variable "virtual_network_gateway_connections" {
  description = "Virtual Network Gateway Connections"
  type = map(object({
    resource_group = object({
      id       = string
      name     = string
      location = string
    })
    location                     = optional(string) // Location of the gateway, if not specified, it will use the location of the resource group
    name                         = optional(string) // Name of the gateway, if not specified, it will use the name of the resource group
    type                         = string
    virtual_network_gateway_id   = string
    express_route_circuit_id     = optional(string) // Optional, if not specified, it will not be used
    local_network_gateway_id     = optional(string) // Optional, if not specified, it will not be used
    connection_protocol          = optional(string) // Optional, if not specified, it will not be used
    dpd_timeout_seconds          = optional(number) // Optional, if not specified, it will not be used
    express_route_gateway_bypass = optional(bool)   // Optional, if not specified, it will not be used
    ipsec_policies = optional(list(object({
      dh_group         = string
      ike_encryption   = string
      ike_integrity    = string
      ipsec_encryption = string
      ipsec_integrity  = string
      pfs_group        = string
      sa_lifetime      = number
    })), [])
    tags = optional(map(string), {})
  }))
  default = {}
}

