data "terraform_remote_state" "networking" {
  backend = "s3"

  config = {
    bucket  = "terraform-states-725631383359-us-east-2-an"
    key     = "networking/terraform.tfstate"
    region  = "us-east-2"
    profile = "personal-sandbox"
  }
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