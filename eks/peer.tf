# noinspection HILUnresolvedReference
resource "aws_vpc_peering_connection" "main" {
  peer_vpc_id = local.networking.vpc_id
  vpc_id      = aws_vpc.main.id
  auto_accept = true

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  tags = {
    Name = "eks-sandbox"
  }
}

# noinspection HILUnresolvedReference
resource "aws_route" "requester" {
  for_each = {
    private       = aws_route_table.private.id,
    control_plane = aws_route_table.control_plane.id
  }

  route_table_id            = each.value
  destination_cidr_block    = local.networking.vpc_cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.main.id
}

# noinspection HILUnresolvedReference
resource "aws_route" "accepter" {
  for_each = {
    private  = local.networking.private_rtb_ids
    isolated = local.networking.isolated_rtb_ids
  }

  route_table_id            = each.value
  destination_cidr_block    = local.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.main.id
}
