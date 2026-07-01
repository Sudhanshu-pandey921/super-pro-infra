output "resource_group_name" {
  value = module.resource_group.resource_group_name
}

output "vnet_name" {
  value = module.vnet.vnet_name
}

output "subnet_ids" {
  value = module.subnet.subnet_ids
}

output "public_ip_address" {
  value = module.public_ip.public_ip_address
}

output "vm_id" {
  value = module.vm.vm_id
}
