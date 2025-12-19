resource "azurerm_public_ip" "public_ips" {
  for_each = var.public_ips

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
  sku                 = lookup(each.value, "sku", "Standard")
  domain_name_label   = lookup(each.value, "domain_name_label", null)
  zones               = lookup(each.value, "zones", null)
  tags                = lookup(each.value, "tags", null)
}
