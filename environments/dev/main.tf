module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "networking" {
  source     = "../../modules/azurerm_networking"
  networks   = var.networks
  depends_on = [module.resource_group]
}

module "public_ip" {
  source     = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
  depends_on = [module.resource_group]
}

module "compute" {
  source     = "../../modules/azurerm_compute"
  vms        = var.vms
  nic        = var.nic
  depends_on = [module.networking, module.public_ip]
}