terraform {
  backend "s3" {
    key          = "cicd-test/terraform.tfstate"
  }
}