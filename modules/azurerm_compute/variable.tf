variable "vms" {
    type = map(object({
        name                = string
        location            = string
        resource_group_name = string
        network_interface_ids = list(string)
        network_interface_name = string
        vm_size            = string
        admin_username     = string
        admin_password     = string
        tags               = optional(map(string))
    }))
  
}
variable "nic" {
    type = map(object({
        name                = string
        location            = string
        resource_group_name = string
        tags               = optional(map(string))

        ip_configuration = object({
        subnet_name         = string
        vnet_name           = string
        rg_name             = string
        pip_name            = string
        private_ip_alloc    = string
        })
    }))
    default = {}
}

  
