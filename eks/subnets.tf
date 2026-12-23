resource "aws_subnet" "public" {
  for_each = local.subnet_cidrs.public

  vpc_id               = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block           = each.value

  tags = {
    Name                     = "${local.vpc_name}-public-${each.key}"
    SubnetType               = "PUBLIC"
    "kubernetes.io/role/elb" = 1
  }
}

resource "aws_subnet" "private" {
  for_each = local.subnet_cidrs.private

  vpc_id               = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block           = each.value

  tags = {
    Name                              = "${local.vpc_name}-private-${each.key}"
    SubnetType                        = "PRIVATE"
    "kubernetes.io/role/internal-elb" = 1
  }
}

resource "aws_subnet" "control_plane" {
  for_each = local.subnet_cidrs.control_plane

  vpc_id               = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block           = each.value

  tags = {
    Name       = "${local.vpc_name}-control-plane-${each.key}"
    SubnetType = "PRIVATE"
  }
}
