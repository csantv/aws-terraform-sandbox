resource "aws_eip" "main" {
  count = var.enable_eks ? 1 : 0

  domain = "vpc"

  tags = {
    Name = "${local.vpc_name}-nat-eip"
  }
}

resource "aws_nat_gateway" "main" {
  count = length(aws_eip.main)

  allocation_id     = aws_eip.main[count.index].id
  subnet_id         = values(aws_subnet.public)[0].id
  connectivity_type = "public"

  depends_on = [
    aws_internet_gateway.main
  ]

  tags = {
    Name = "${local.vpc_name}-nat"
  }
}