resource "aws_eip" "nat" {
  for_each = local.use_nat_gw ? local.az_map : {}

  domain = "vpc"

  tags = {
    Name = "${var.vpc_name}-nat-eip-${each.key}"
  }
}

resource "aws_nat_gateway" "main" {
  for_each = aws_eip.nat

  allocation_id     = each.value.id
  subnet_id         = aws_subnet.public[each.key].id
  connectivity_type = "public"

  depends_on = [
    aws_internet_gateway.main
  ]

  tags = {
    Name = "${var.vpc_name}-nat-${each.key}"
  }
}

module "fck_nat" {
  count = local.use_fck_nat ? 1 : 0

  source  = "RaJiska/fck-nat/aws"
  version = "1.6.1"

  name                 = "${var.vpc_name}-fck-nat"
  vpc_id               = aws_vpc.main.id
  subnet_id            = values(aws_subnet.public)[0].id
  instance_type        = "t4g.micro"
  ha_mode              = false
  credit_specification = "standard"

  update_route_tables = true
  route_tables_ids = {
    for az, rt in aws_route_table.private : az => rt.id
  }
}