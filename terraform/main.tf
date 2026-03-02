module "vpc" {
  source = "./modules/vpc"

  vpc_cidr       = var.vpc_cidr
  public_subnet  = var.public_subnet
  private_subnet = var.private_subnet
  env            = var.env
}

module "security_group" {
  source = "./modules/security-group"

  vpc_id = module.vpc.vpc_id
  env    = var.env
}

module "keypair" {
  source = "./modules/key-pair"

  key_name = var.key_name
  env      = var.env
}

module "ec2" {
  source = "./modules/ec2"

  ami               = var.ami
  instance_type     = var.instance_type
  key_name          = module.keypair.key_name
  env               = var.env

  public_subnet_id  = module.vpc.public_subnet_id
  private_subnet_id = module.vpc.private_subnet_id

  bastion_sg_id     = module.security_group.bastion_sg_id
  db_sg_id          = module.security_group.db_sg_id
}