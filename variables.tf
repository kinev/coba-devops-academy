variable "cidr_block" {
  description = "CIDR Block of the VPC"
  default = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "Name of the VPC"
}

variable "private_subnets" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  description = "Private subnets"
}

variable "public_subnets" {
  type        = list(string)
  default     = ["10.0.5.0/24", "10.0.6.0/24", "10.0.7.0/24"]
  description = "Public subnets"
}

variable "ec2_ami" {
  description = "AMI of the Image for the EC2 instance"
}

variable "ec2_instance_type" {
  description = "Instance type for the EC2 instance"
  default = "t3.micro"
}