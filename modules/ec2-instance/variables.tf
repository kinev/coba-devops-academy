variable "ec2_ami" {
  description = "AMI of the Image for the EC2 instance"
}

variable "ec2_instance_type" {
  description = "Instance type for the EC2 instance"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "IDs of private subnets we want EC2 instances in"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "IDs of public subnets we want EC2 instances in"
}

variable "sg_group_id" {
  
}