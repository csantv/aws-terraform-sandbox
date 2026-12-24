resource "aws_codeconnections_connection" "github" {
  name = "sandbox-github-connection"
  provider_type = "GitHub"
}
