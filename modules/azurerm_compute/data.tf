data "azurerm_subnet" "subnet" {
  for_each             = var.nic
  name                 = each.value.ip_configuration.subnet_name
  virtual_network_name = each.value.ip_configuration.vnet_name
  resource_group_name  = each.value.ip_configuration.rg_name
}

data "azurerm_public_ip" "pip" {
  for_each            = var.nic
  name                = each.value.ip_configuration.pip_name
  resource_group_name = each.value.ip_configuration.rg_name
}
