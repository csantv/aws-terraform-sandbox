resource "aws_vpc_endpoint" "gateway" {
  for_each = toset(["s3", "dynamodb"])

  vpc_id            = aws_vpc.main.id
  vpc_endpoint_type = "Gateway"
  service_name      = "com.amazonaws.${data.aws_region.current.region}.${each.key}"

  route_table_ids = concat(
    [
      aws_route_table.public.id,
      aws_route_table.isolated.id
    ],
    [
      for rt in aws_route_table.private : rt.id
    ]
  )

  tags = {
    Name = "${var.vpc_name}-${each.key}-endpoint"
  }
}

resource "aws_security_group" "instance_connect" {
  vpc_id      = aws_vpc.main.id
  name        = "${var.vpc_name}-instance-connect"
  description = "Security group for EC2 Instance Connect Endpoint"
}

resource "aws_vpc_security_group_egress_rule" "instance_connect_ssh" {
  security_group_id = aws_security_group.instance_connect.id

  cidr_ipv4   = aws_vpc.main.cidr_block
  ip_protocol = "tcp"
  from_port   = 22
  to_port     = 22
  description = "SSH"
}

resource "aws_ec2_instance_connect_endpoint" "instance_connect" {
  subnet_id = values(aws_subnet.isolated)[0].id

  security_group_ids = [
    aws_security_group.instance_connect.id
  ]

  tags = {
    Name = "${var.vpc_name}-instance-connect"
  }
}

resource "aws_security_group" "instance_connect_access" {
  #checkov:skip=CKV2_AWS_5:Shared security group for other instances
  vpc_id      = aws_vpc.main.id
  name        = "${var.vpc_name}-instance-connect-access"
  description = "Allow SSH from EC2 Instance Connect Endpoint"
}

resource "aws_vpc_security_group_ingress_rule" "instance_connect_access_ssh" {
  #checkov:skip=CKV_AWS_24:Ingress is allowed only from the security group
  security_group_id = aws_security_group.instance_connect_access.id

  referenced_security_group_id = aws_security_group.instance_connect.id

  ip_protocol = "tcp"
  from_port   = 22
  to_port     = 22
  description = "SSH"
}