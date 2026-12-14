locals {
  iam_service_principals = {
    lambda         = "lambda.amazonaws.com"
    ec2            = "ec2.amazonaws.com"
    ecs            = "ecs.amazonaws.com"
    ecs_tasks      = "ecs-tasks.amazonaws.com"
    eks            = "eks.amazonaws.com"
    eks_pods       = "pods.eks.amazonaws.com"
    step_functions = "states.amazonaws.com"
    eventbridge    = "events.amazonaws.com"
    scheduler      = "scheduler.amazonaws.com"
    codebuild      = "codebuild.amazonaws.com"
    codepipeline   = "codepipeline.amazonaws.com"
    vpc_flow_logs  = "vpc-flow-logs.amazonaws.com"
    apigateway     = "apigateway.amazonaws.com"
    glue           = "glue.amazonaws.com"
  }

  iam_assume_role_policies = {
    for name, policy in data.aws_iam_policy_document.assume_role :
    name => policy.json
  }
}

data "aws_iam_policy_document" "assume_role" {
  for_each = local.iam_service_principals

  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = [each.value]
    }
  }
}