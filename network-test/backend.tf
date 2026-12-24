terraform {
  backend "s3" {
    key          = "network-test/terraform.tfstate"
  }
}