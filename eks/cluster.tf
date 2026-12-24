resource "aws_eks_cluster" "main" {
  count    = var.enable_eks ? 1 : 0
  name     = local.cluster_name
  role_arn = aws_iam_role.cluster.arn
  version  = local.kubernetes_version

  access_config {
    authentication_mode = "API"
  }

  enabled_cluster_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  vpc_config {
    subnet_ids              = values(aws_subnet.control_plane)[*].id
    endpoint_private_access = true
    endpoint_public_access  = false
  }

  depends_on = [
    aws_cloudwatch_log_group.cluster,
    aws_iam_role_policy_attachment.cluster_AmazonEKSClusterPolicy
  ]
}

resource "aws_eks_access_entry" "main" {
  count = length(aws_eks_cluster.main)

  cluster_name  = aws_eks_cluster.main[count.index].name
  principal_arn = "arn:aws:iam::${local.account_id}:role/managed/AccountFullAccessRole"
  type          = "STANDARD"
}

resource "aws_eks_access_policy_association" "main" {
  count = length(aws_eks_cluster.main)

  cluster_name  = aws_eks_cluster.main[count.index].name
  principal_arn = aws_eks_access_entry.main[count.index].principal_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }
}

resource "aws_cloudwatch_log_group" "cluster" {
  count    = var.enable_eks ? 1 : 0

  name              = "/aws/eks/${local.cluster_name}/cluster"
  retention_in_days = 7
  log_group_class   = "STANDARD"
}