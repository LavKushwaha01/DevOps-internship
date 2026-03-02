
output "db_private_ip" {
  value = module.ec2.db_private_ip
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_id" {
  value = module.vpc.public_subnet_id
}

output "private_subnet_id" {
  value = module.vpc.private_subnet_id
}


output "db_sg_id" {
  value = module.security_group.db_sg_id
}
output "bastion_public_ip" {
  value = module.ec2.bastion_public_ip
}
