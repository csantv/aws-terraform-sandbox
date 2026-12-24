data "terraform_remote_state" "networking" {
  backend = "s3"

  config = merge(local.backend, {
    key = "networking/terraform.tfstate"
  })
}

data "archive_file" "code" {
  type        = "zip"
  output_path = "${path.module}/.terraform/network_test.zip"
  source_dir  = "${path.module}/src"
}