module "resource_group" {
  source   = "./modules/resource-group"
  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

module "vnet" {
  source              = "./modules/vnet"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  vnet_name           = var.vnet_name
  address_space       = var.address_space
  tags                = local.common_tags
  depends_on = [module.resource_group]
}

module "subnet" {
  source              = "./modules/subnet"
  resource_group_name = module.resource_group.resource_group_name
  virtual_network_name = module.vnet.vnet_name
  subnets             = var.subnets
  depends_on = [module.resource_group, module.vnet]
}

module "nsg" {
  source              = "./modules/nsg"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  nsg_name            = var.nsg_name
  rules               = var.nsg_rules
  tags                = local.common_tags
  depends_on = [module.resource_group]
}

module "public_ip" {
  source              = "./modules/public-ip"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  public_ip_name      = var.public_ip_name
  tags                = local.common_tags
  depends_on = [module.resource_group]
}

module "nic" {
  source              = "./modules/nic"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  nic_name            = var.nic_name
  subnet_id           = module.subnet.subnet_ids[var.subnets[0].name]
  public_ip_id        = module.public_ip.public_ip_id
  tags                = local.common_tags
  depends_on = [module.subnet, module.public_ip]
}

module "nsg_association" {
  source                    = "./modules/nsg-association"
  network_interface_id      = module.nic.nic_id
  network_security_group_id = module.nsg.nsg_id
  depends_on = [module.nic, module.nsg]
}

module "vm" {
  source              = "./modules/vm"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  vm_name             = var.vm_name
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  nic_id              = module.nic.nic_id
  
  image_publisher     = var.image_publisher
  image_offer         = var.image_offer
  image_sku           = var.image_sku
  image_version       = var.image_version
  tags                = local.common_tags
  depends_on = [module.resource_group, module.nic]
}
