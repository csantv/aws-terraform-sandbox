resource "aws_eks_addon" "pod_identity" {
  count = length(aws_eks_cluster.main)

  addon_name   = "eks-pod-identity-agent"
  cluster_name = aws_eks_cluster.main[count.index].name
}

resource "aws_eks_addon" "vpc_cni" {
  count = length(aws_eks_cluster.main)

  addon_name   = "vpc-cni"
  cluster_name = aws_eks_cluster.main[count.index].name

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"

  configuration_values = jsonencode({
    env = {
      ENABLE_PREFIX_DELEGATION = "true"
      WARM_PREFIX_TARGET       = "1"
    }
  })

  depends_on = [
    aws_eks_addon.pod_identity,
    aws_eks_pod_identity_association.vpc_cni
  ]
}

resource "aws_eks_pod_identity_association" "vpc_cni" {
  count = length(aws_eks_cluster.main)

  cluster_name = aws_eks_cluster.main[count.index].name
  namespace       = "kube-system"
  role_arn        = aws_iam_role.vpc_cni.arn
  service_account = "aws-node"

  depends_on = [
    aws_iam_role_policy_attachment.vpc_cni_AmazonEKS_CNI_Policy
  ]
}