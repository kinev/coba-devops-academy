# provider "aws" {
#   region = var.region
# }

# resource "aws_eip" "client_demo_instance_eip" {
#   instance = aws_instance.client_demo_instance.id
#   domain   = "vpc"

#   tags = {
#     Name = "${var.client}_${terraform.workspace}_elastic_ip"
#     Client = var.client
#   }
# }

# resource "aws_volume_attachment" "client_demo_instance_ebs_att" {
#   device_name = "/dev/sdh"
#   volume_id   = aws_ebs_volume.client_demo_instance_ebs.id
#   instance_id = aws_instance.client_demo_instance.id
#   force_detach = true
# }

# resource "aws_route_table_association" "client_public_subnet_igw" {
#   subnet_id      = aws_subnet.client_public_subnet.id
#   route_table_id = aws_route_table.client_igw_rt.id
}