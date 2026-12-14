provider "aws" {
  region  = "us-east-2"
  profile = "personal-sandbox"

  assume_role {
    role_arn     = "arn:aws:iam::725631383359:role/TerraformExecutionRole"
    session_name = "sandbox-session"
  }

  default_tags {
    tags = {
      ManagedBy = "Terraform"
      Project   = "Network-test"
    }
  }
}