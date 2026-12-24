resource "aws_lambda_function" "main" {
  # noinspection HILUnresolvedReference
  function_name = "${local.networking.vpc_name}-network-test"
  role          = aws_iam_role.main.arn

  runtime = "python3.15"
  handler = "lambda_function.lambda_handler"

  filename         = data.archive_file.code.output_path
  source_code_hash = data.archive_file.code.output_base64sha256

  memory_size   = 512
  timeout       = 300
  architectures = ["arm64"]

  # noinspection HILUnresolvedReference
  vpc_config {
    security_group_ids = [aws_security_group.main.id]
    subnet_ids         = slice(values(local.networking.private_subnet_ids), 0, min(2, length(local.networking.private_subnet_ids)))
  }

  ephemeral_storage {
    size = 512
  }

  depends_on = [
    aws_iam_role_policy_attachment.vpc
  ]
}
