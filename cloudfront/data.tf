data "terraform_remote_state" "dns" {
  backend = "s3"

  config = merge(local.backend, {
    key = "dns/terraform.tfstate"
  })
}