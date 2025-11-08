# VPC Output
output "vpc_name" {
  value = aws_vpc.demo_vpc.tags["Name"]
}

output "vpc_id" {
  value = aws_vpc.demo_vpc.id
}

# Subnet Output
output "subnet_name" {
  value = aws_subnet.demo_subnet.tags["Name"]
}

output "subnet_id" {
  value = aws_subnet.demo_subnet.id
}

# Security Group Output
output "security_group_name" {
  value = aws_security_group.demo_sg.tags["Name"]
}

output "security_group_id" {
  value = aws_security_group.demo_sg.id
}

# EC2 Outputs
output "ec2_instance_name" {
  value = aws_instance.demo_ec2.tags["Name"]
}

output "ec2_instance_id" {
  value = aws_instance.demo_ec2.id
}

output "ec2_public_ip" {
  value = aws_instance.demo_ec2.public_ip
}

