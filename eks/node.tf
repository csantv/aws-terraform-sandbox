resource "aws_launch_template" "main" {
  count = length(aws_eks_cluster.main)

  name_prefix = "${local.cluster_name}-worker-"

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${local.cluster_name}-worker"
    }
  }

  tag_specifications {
    resource_type = "volume"

    tags = {
      Name = "${local.cluster_name}-worker-root"
    }
  }

  metadata_options {
    http_tokens            = "required"
    instance_metadata_tags = "enabled"
  }

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 20
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true
    }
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

  launch_template {
    id      = aws_launch_template.main[count.index].id
    version = aws_launch_template.main[count.index].latest_version
  }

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