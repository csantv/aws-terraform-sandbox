resource "aws_eip" "nat" {
  for_each = var.enable_nat_gw ? local.az_map : {}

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