data "terraform_remote_state" "networking" {
  backend = "s3"

  config = merge(local.backend, {
    key     = "networking/terraform.tfstate"
  })
}