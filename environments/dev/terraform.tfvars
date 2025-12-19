rgs = {
  rg1 = {
    name       = "dev-rg-001"
    location   = "west us"
    managed_by = "terraform"
    tags = {
      environment = "development"
      project     = "todoapp"
    }
  }
  rg2 = {
    name     = "dev-rg-002"
    location = "West US"
    tags = {
      environment = "development"
      project     = "todoapp"
    }
  }
}

networks = {
  vnet1 = {
    name                = "dev-vnet-001"
    address_space       = ["10.10.0.0/16"]
    location            = "west us"
    resource_group_name = "dev-rg-001"
    subnets = [
      {
        name             = "default"
        address_prefixes = ["10.10.1.0/24"]
      }
    ]
  }
  vnet2 = {
    name                = "dev-vnet-002"
    address_space       = ["10.11.0.0/16"]
    location            = "West US"
    resource_group_name = "dev-rg-002"
    subnets = [
      {
        name             = "default"
        address_prefixes = ["10.11.1.0/24"]
      }
    ]
    tags = {
      environment = "development"
      project     = "todoapp"
    }
  }
}

public_ips = {
  ip1 = {
    name                = "dev-public-ip-001"
    resource_group_name = "dev-rg-001"
    location            = "west us"
    allocation_method   = "Static"
    sku                 = "Standard"
    domain_name_label   = "dev-todoapp-ip"
  }
  ip2 = {
    name                = "dev-public-ip-002"
    resource_group_name = "dev-rg-002"
    location            = "West US"
    allocation_method   = "Static"
  }
}

nic = {
  nic1 = {
    name                = "dev-nic-01"
    location            = "west us"
    resource_group_name = "dev-rg-001"
    ip_configuration = {
      subnet_name      = "default"
      vnet_name        = "dev-vnet-001"
      rg_name          = "dev-rg-001"
      pip_name         = "dev-public-ip-001"
      private_ip_alloc = "Dynamic"
    }
  }

  nic2 = {
    name                = "dev-nic-002"
    location            = "West US"
    resource_group_name = "dev-rg-002"
    ip_configuration = {
      subnet_name      = "default"
      vnet_name        = "dev-vnet-002"
      rg_name          = "dev-rg-002"
      pip_name         = "dev-public-ip-002"
      private_ip_alloc = "Dynamic"
    }
  }
}

vms = {
  vm1 = {
    name                   = "dev-vm-001"
    location               = "West US"
    resource_group_name    = "dev-rg-001"
    nic_name               = "dev-nic-01"
    network_interface_name = "dev-nic-01"
    network_interface_ids  = []
    size                   = "Standard_B1s"
    vm_size                = "Standard_B1s"
    admin_username         = "adminuser"
    admin_password         = "P@ssw0rd123!DevOps"
  }
  vm2 = {
    name                   = "dev-vm-002"
    location               = "West US"
    resource_group_name    = "dev-rg-002"
    nic_name               = "dev-nic-002"
    network_interface_name = "dev-nic-002"
    network_interface_ids  = []
    size                   = "Standard_B1s"
    vm_size                = "Standard_B1s"
    admin_username         = "adminuser"
    admin_password         = "P@ssw0rd123!DevOps"
  }
}