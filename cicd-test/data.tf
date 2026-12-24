data "terraform_remote_state" "github" {
  backend = "s3"

  config = merge(local.backend, {
    key = "github/terraform.tfstate"
  })
}