output "public_subnet_ids" {
  value = aws_subnet.public_subnets.*.id
}

output "private_subnet_ids" {
  value = aws_subnet.private_subnets.*.id
}

output "sg_group" {
  value = aws_security_group.sg_group
}

output "my_vpc" {
  value = aws_vpc.my_vpc
}