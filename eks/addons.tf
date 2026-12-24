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
}

resource "aws_eks_pod_identity_association" "vpc_cni" {
  count = length(aws_eks_cluster.main)

  cluster_name    = aws_eks_cluster.main[count.index].name
  namespace       = "kube-system"
  role_arn        = aws_iam_role.vpc_cni.arn
  service_account = "aws-node"
}

resource "aws_eks_addon" "cloudwatch" {
  count = length(aws_eks_cluster.main)

  addon_name   = "amazon-cloudwatch-observability"
  cluster_name = aws_eks_cluster.main[count.index].name

  configuration_values = jsonencode({
    containerInsights = {
      enabled = false
    }

    containerLogs = {
      enabled = false
    }

    applicationSignals = {
      enabled = false
    }

    otelContainerInsights = {
      enabled = true
    }

    otelPrometheusMonitor = {
      enabled = false
    }

    otlp = {
      enabled = false
    }
  })
}

resource "aws_eks_pod_identity_association" "cloudwatch" {
  count = length(aws_eks_cluster.main)

  cluster_name    = aws_eks_cluster.main[count.index].name
  namespace       = "amazon-cloudwatch"
  role_arn        = aws_iam_role.cloudwatch.arn
  service_account = "cloudwatch-agent"
}