resource "aws_subnet" "public" {
  for_each = local.az_map

  vpc_id                  = aws_vpc.main.id
  availability_zone       = each.key
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, each.value)
  map_public_ip_on_launch = true

  tags = {
    Name       = "${var.vpc_name}-public-${each.key}"
    SubnetType = "PUBLIC"
  }
}

resource "aws_subnet" "private" {
  for_each = local.az_map

  vpc_id            = aws_vpc.main.id
  availability_zone = each.key
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, each.value + 10)

  tags = {
    Name       = "${var.vpc_name}-private-${each.key}"
    SubnetType = "PRIVATE"
  }
}

resource "aws_subnet" "isolated" {
  for_each = local.az_map

  vpc_id            = aws_vpc.main.id
  availability_zone = each.key
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, each.value + 20)

  tags = {
    Name       = "${var.vpc_name}-isolated-${each.key}"
    SubnetType = "PRIVATE_ISOLATED"
  }
}