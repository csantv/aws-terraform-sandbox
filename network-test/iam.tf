resource "aws_iam_role" "main" {
  name_prefix        = "network-test-"
  assume_role_policy = local.iam_assume_role_policies["lambda"]
}

data "aws_iam_policy_document" "lambda_policy" {
  statement {
    effect = "Allow"
    actions = [
      "s3:ListAllMyBuckets",
      "dynamodb:ListTables"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy_attachment" "vpc" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
  role       = aws_iam_role.main.name
}

resource "aws_iam_role_policy" "lambda" {
  policy = data.aws_iam_policy_document.lambda_policy.json
  role   = aws_iam_role.main.name
  name   = "network-test-permissions"
}