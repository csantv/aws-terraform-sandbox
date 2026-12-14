resource "aws_iam_role" "main" {
  name_prefix        = "network-test-"
  assume_role_policy = local.iam_assume_role_policies["lambda"]
}

resource "aws_iam_role_policy_attachment" "vpc" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
  role       = aws_iam_role.main.name
}