module "fck_nat" {
  count = local.use_fck_nat ? 1 : 0

  source  = "RaJiska/fck-nat/aws"
  version = "1.6.1"

  name                          = "${var.vpc_name}-fck-nat"
  vpc_id                        = aws_vpc.main.id
  subnet_id                     = values(aws_subnet.public)[0].id
  instance_type                 = "t4g.micro"
  ha_mode                       = false
  credit_specification          = "standard"
  additional_security_group_ids = [aws_security_group.instance_connect_access.id]

  update_route_tables = true
  route_tables_ids = {
    for az, rt in aws_route_table.private : az => rt.id
  }
}