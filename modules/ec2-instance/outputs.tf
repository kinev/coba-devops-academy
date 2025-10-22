output "public_ec2_instances" {
    value = {
        "name": aws_instance.public_ec2_instances.*.tags_all.Name
    }
}

output "private_ec2_instances" {
    value = {
        "name": aws_instance.private_ec2_instances.*.tags_all.Name
    }
}