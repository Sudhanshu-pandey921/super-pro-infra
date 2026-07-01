variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  default     = "rg-demo-dev"
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default = {
    project = "terraform-azure-infra"
    owner   = "devops"
  }
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
  default     = "vnet-demo-dev"
}

variable "address_space" {
  description = "CIDR block for VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "List of subnets to create"
  type = list(object({
    name             = string
    address_prefixes = list(string)
  }))
  default = [
    {
      name             = "default"
      address_prefixes = ["10.0.1.0/24"]
    }
  ]
}

variable "nsg_name" {
  description = "Network security group name"
  type        = string
  default     = "nsg-demo-dev"
}

variable "nsg_rules" {
  description = "NSG rules"
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
  default = [
    {
      name                       = "AllowSSH"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]
}

variable "public_ip_name" {
  description = "Public IP name"
  type        = string
  default     = "pip-demo-dev"
}

variable "nic_name" {
  description = "NIC name"
  type        = string
  default     = "nic-demo-dev"
}

variable "vm_name" {
  description = "Virtual machine name"
  type        = string
  default     = "vm-demo-dev"
}

variable "vm_size" {
  description = "VM size"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Admin username for Linux VM"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Admin password for Linux VM"
  type        = string
  default     = "P@ssw0rd1234!Temp"
  sensitive   = true
}

variable "os_disk_size_gb" {
  description = "OS disk size"
  type        = number
  default     = 30
}

variable "image_publisher" {
  description = "Image publisher"
  type        = string
  default     = "Canonical"
}

variable "image_offer" {
  description = "Image offer"
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "image_sku" {
  description = "Image SKU"
  type        = string
  default     = "22_04-lts-gen2"
}

variable "image_version" {
  description = "Image version"
  type        = string
  default     = "latest"
}
