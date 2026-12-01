output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_id" {
  value = module.public_subnet.subnet_id
}

output "private_subnet_id" {
  value = module.private_subnet.subnet_id
}

output "internet_gateway_id" {
  value = module.igw.igw_id
}

output "public_route_table_id" {
  value = module.public_route_table.route_table_id
}

output "private_route_table_id" {
  value = module.private_route_table.route_table_id
}

output "security_group_id" {
  value = module.security_group.security_group_id
}

output "public_instance_id" {
  value = module.public_ec2.instance_id
}

output "private_instance_id" {
  value = module.private_ec2.instance_id
}

output "public_instance_ip" {
  value = module.public_ec2.public_ip
}

output "private_instance_ip" {
  value = module.private_ec2.private_ip
}
