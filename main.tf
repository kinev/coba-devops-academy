data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source          = "./modules/vpc"
  cidr_block      = var.cidr_block
  vpc_name        = var.vpc_name
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets
  available_azs   = data.aws_availability_zones.available
}

module "custom_ec2" {
  source                     = "./modules/ec2-instance"
  ec2_ami                    = var.ec2_ami
  ec2_instance_type          = var.ec2_instance_type
  public_subnet_ids          = module.vpc.public_subnet_ids
  private_subnet_ids         = module.vpc.private_subnet_ids
  sg_group_id                = module.vpc.sg_group.id
}