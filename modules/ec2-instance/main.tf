resource "aws_instance" "private_ec2_instances" {
  count = length(var.private_subnet_ids)
  ami = var.ec2_ami
  instance_type = var.ec2_instance_type
  subnet_id = var.private_subnet_ids[count.index]

  key_name = "test vpc ec2"

  vpc_security_group_ids = [var.sg_group_id]

  # user_data = "${file("./init.sh")}"

  tags = {
    Name = "Private Demo Instance ${count.index + 1}"
  }
}

resource "aws_instance" "public_ec2_instances" {
  count = length(var.public_subnet_ids)
  ami = var.ec2_ami
  instance_type = var.ec2_instance_type
  subnet_id = var.public_subnet_ids[count.index]

  key_name = "test vpc ec2"

  vpc_security_group_ids = [var.sg_group_id]

  # user_data = "${file("./init.sh")}"

  tags = {
    Name = "Public Demo Instance ${count.index + 1}"
  }
}

resource "aws_eip" "ec2_public_instance_eips" {
  count = length(aws_instance.public_ec2_instances)
  instance = aws_instance.public_ec2_instances[count.index].id
  domain   = "vpc"

  tags = {
    Name = "${aws_instance.public_ec2_instances[count.index].tags_all.Name} Elastic IP"
  }
}