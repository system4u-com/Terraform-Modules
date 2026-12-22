variable "local_network_gateways" {
  description = "Local Network Gateways"
  type = map(object({
    resource_group = object({
      id       = string
      name     = string
      location = string
    })
    location = optional(string) // Location of the gateway, if not specified, it will use the location of the resource group
    name     = optional(string) // Name of the gateway, if not specified, it will use the name of the resource group
    gateway_address = string
    address_space   = list(string)
    tags = optional(map(string), {})
  }))
  default = {}
}