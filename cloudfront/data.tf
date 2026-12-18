data "terraform_remote_state" "dns" {
  backend = "s3"

  config = {
    bucket  = "terraform-states-725631383359-us-east-2-an"
    key     = "dns/terraform.tfstate"
    region  = "us-east-2"
    profile = "personal-sandbox"
  }
}