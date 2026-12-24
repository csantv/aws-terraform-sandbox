data "terraform_remote_state" "networking" {
  backend = "s3"

  config = merge(local.backend, {
    key     = "networking/terraform.tfstate"
  })
}

data "aws_iam_policy_document" "pod_identity" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }

    actions = [
      "sts:AssumeRole",
      "sts:TagSession"
    ]
  }
}