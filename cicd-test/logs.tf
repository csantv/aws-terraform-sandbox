resource "aws_cloudwatch_log_group" "main" {
  name              = "/aws/codebuild/cicd-test"
  retention_in_days = 7
  log_group_class   = "INFREQUENT_ACCESS"
}