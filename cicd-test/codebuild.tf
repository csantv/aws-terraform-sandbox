resource "aws_codebuild_project" "runner" {
  name         = "cicd-test"
  description  = "Github Actions test runner"
  service_role = aws_iam_role.runner.arn

  build_timeout = 15

  artifacts {
    type = "NO_ARTIFACTS"
  }

  environment {
    compute_type = "BUILD_GENERAL1_SMALL"
    image        = "aws/codebuild/amazonlinux-aarch64-standard:4.0"
    type         = "ARM_CONTAINER"
    host_kernel  = "LINUX_KERNEL_6"
  }

  source {
    type     = "GITHUB"
    location = "https://github.com/csantv/aws-terraform-sandbox.git"

    auth {
      resource = "arn:aws:codeconnections:us-east-2:725631383359:connection/62021eef-50ad-47be-9e1a-9bd8e955a2d8"
      type     = "CODECONNECTIONS"
    }
  }

  logs_config {
    cloudwatch_logs {
      status     = "ENABLED"
      group_name = aws_cloudwatch_log_group.main.name
    }
  }
}

resource "aws_codebuild_webhook" "runner" {
  project_name = aws_codebuild_project.runner.name
  build_type   = "BUILD"

  filter_group {
    filter {
      type    = "EVENT"
      pattern = "WORKFLOW_JOB_QUEUED"
    }
  }
}