output "vpc_id" {
  value = aws_vpc.main.id
}

output "vpc_name" {
  value = var.vpc_name
}

output "vpc_cidr_block" {
  value = aws_vpc.main.cidr_block
}

output "availability_zones" {
  value = local.availability_zones
}

output "public_subnet_ids" {
  value = {
    for az, subnet in aws_subnet.public :
    az => subnet.id
  }
}

output "private_subnet_ids" {
  value = {
    for az, subnet in aws_subnet.private :
    az => subnet.id
  }
}

output "isolated_subnet_ids" {
  value = {
    for az, subnet in aws_subnet.isolated :
    az => subnet.id
  }
}

output "public_rtb_ids" {
  value = aws_route_table.public.id
}

output "private_rtb_ids" {
  value = aws_route_table.private.id
}

output "isolated_rtb_ids" {
  value = aws_route_table.isolated.id
}

output "ec2_instance_connect_sg_id" {
  value = aws_security_group.instance_connect.id
}

output "ec2_instance_connect_access_sg_id" {
  value = aws_security_group.instance_connect_access.id
}