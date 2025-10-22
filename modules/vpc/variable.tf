variable "cidr_block" {
    description = "CIDR Block of the VPC"
}

variable "vpc_name" {
    default = "Name of the VPC"
}

variable "private_subnets" {
    description = "Private subnets"
}

variable "public_subnets" {
    description = "Public subnets"
}

variable "available_azs" {
    description = "Available Availability Zones"
}

