resource "aws_eks_cluster" "main" {
  count    = var.enable_eks ? 1 : 0
  name     = local.cluster_name
  role_arn = aws_iam_role.cluster.arn
  version  = local.kubernetes_version

  access_config {
    authentication_mode = "API"
  }

  vpc_config {
    subnet_ids              = values(aws_subnet.control_plane)[*].id
    endpoint_private_access = true
    endpoint_public_access  = false
  }

  depends_on = [
    aws_iam_role_policy_attachment.cluster_AmazonEKSClusterPolicy
  ]
}

resource "aws_eks_access_entry" "main" {
  count = length(aws_eks_cluster.main)

  cluster_name  = aws_eks_cluster.main[count.index].name
  principal_arn = "arn:aws:iam::725631383359:role/managed/AccountFullAccessRole"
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

resource "aws_eks_node_group" "main" {
  count = length(aws_eks_cluster.main)

  cluster_name  = aws_eks_cluster.main[count.index].name
  node_role_arn = aws_iam_role.worker.arn
  subnet_ids    = values(aws_subnet.private)[*].id

  node_group_name = "main"
  ami_type        = "AL2023_ARM_64_STANDARD"
  instance_types  = ["t4g.medium"]
  capacity_type   = "ON_DEMAND"

  disk_size = 20

  scaling_config {
    min_size     = 2
    desired_size = 3
    max_size     = 6
  }

  update_config {
    max_unavailable = 1
  }

  depends_on = [
    aws_route.private_internet,
    aws_iam_role_policy_attachment.worker_AmazonEKSWorkerNodePolicy,
    aws_iam_role_policy_attachment.vpc_cni_AmazonEKS_CNI_Policy,
    aws_iam_role_policy_attachment.worker_AmazonEC2ContainerRegistryPullOnly
  ]
}