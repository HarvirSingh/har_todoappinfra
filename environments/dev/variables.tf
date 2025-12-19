variable "rgs" {
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string))
  }))
}

# variable "vnets" {
#   type = map(object({
#     name                = string
#     address_space       = list(string)
#     location            = string
#     resource_group_name = string
#     tags                = optional(map(string))
#     subnets = optional(list(object({
#       name             = string
#       address_prefixes = list(string)
#     })))
#   }))
# }

variable "public_ips" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
    sku                 = optional(string)
    tags                = optional(map(string))
  }))
}

variable "nic" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    tags                = optional(map(string))

    ip_configuration = map(string) # Change from object to map(string)
  }))
  default = {}
}

variable "vms" {
  type = map(object({
    name                   = string
    location               = string
    resource_group_name    = string
    size                   = string
    admin_username         = string
    admin_password         = string
    nic_name               = string
    network_interface_ids  = list(string)
    tags                   = optional(map(string))
    network_interface_name = string
    vm_size                = string
  }))
}
variable "networks" {

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string))
    subnets = optional(list(object({
      name             = string
      address_prefixes = list(string)
    })), [])
  }))
}
