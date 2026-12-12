terraform {
  backend "s3" {
    bucket       = "terraform-states-725631383359-us-east-2-an"
    key          = "networking/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
    profile      = "personal-sandbox"
  }
}