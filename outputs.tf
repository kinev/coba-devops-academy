output "vpc_id" {
    value = module.vpc.my_vpc.id
}

output "available_azs" {
    value = data.aws_availability_zones.available.*.names
}

output "public_ec2_instances" {
    value = module.custom_ec2.public_ec2_instances.*.name
}

output "private_ec2_instances" {
    value = module.custom_ec2.private_ec2_instances.*.name
}