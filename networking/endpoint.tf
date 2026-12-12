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