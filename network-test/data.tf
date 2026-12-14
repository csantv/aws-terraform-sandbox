data "terraform_remote_state" "networking" {
  backend = "s3"

  config = {
    bucket  = "terraform-states-725631383359-us-east-2-an"
    key     = "networking/terraform.tfstate"
    region  = "us-east-2"
    profile = "personal-sandbox"
  }
}

data "archive_file" "code" {
  type        = "zip"
  output_path = "${path.module}/.terraform/network_test.zip"
  source_dir  = "${path.module}/src"
}