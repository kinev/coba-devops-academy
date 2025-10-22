variable "cidr_block" {
    default = "10.0.0.0/16"
}

variable "vpc_name" {
    default = "DevOps Academy VPC"
}

variable "private_subnets" {
    type = list(string)
    default = ["10.0.1.0/24","10.0.2.0/24","10.0.3.0/24"]
    description = "Private subnets"
}

variable "public_subnets" {
    type = list(string)
    default = ["10.0.5.0/24","10.0.6.0/24","10.0.7.0/24"]
    description = "Public subnets"
}

# variable "available_azs" {
#     type = list(string)
#     default = ["10.0.5.0/24","10.0.6.0/24","10.0.7.0/24"]
#     description = "Default Availability Zones"
# }