# noinspection HILUnresolvedReference
resource "aws_security_group" "main" {
  vpc_id      = local.networking.vpc_id
  name_prefix = "${local.networking.vpc_name}-network-test-"

  depends_on = [
    aws_iam_role_policy_attachment.vpc
  ]

  tags = {
    Name = "${local.networking.vpc_name}-network-test"
  }
}

resource "aws_vpc_security_group_egress_rule" "main" {
  ip_protocol       = "-1"
  security_group_id = aws_security_group.main.id
  cidr_ipv4         = "0.0.0.0/0"
}