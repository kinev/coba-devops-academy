module "vpc" {
  source          = "./modules/vpc"
  cidr_block      = var.cidr_block
  vpc_name        = var.vpc_name
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets
  available_azs   = data.aws_availability_zones.available
}