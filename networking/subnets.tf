resource "aws_subnet" "public" {
  for_each = local.subnet_cidrs.public

  vpc_id               = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block           = each.value

  tags = {
    Name       = "${var.vpc_name}-public-${each.key}"
    SubnetType = "PUBLIC"
  }
}

resource "aws_subnet" "private" {
  for_each = local.subnet_cidrs.private

  vpc_id               = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block           = each.value

  tags = {
    Name       = "${var.vpc_name}-private-${each.key}"
    SubnetType = "PRIVATE"
  }
}

resource "aws_subnet" "isolated" {
  for_each = local.subnet_cidrs.isolated

  vpc_id               = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block           = each.value

  tags = {
    Name       = "${var.vpc_name}-isolated-${each.key}"
    SubnetType = "PRIVATE_ISOLATED"
  }
}