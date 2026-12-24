locals {
  backend  = jsondecode(file("${path.root}/../sandbox.s3.tfbackend.json"))
  provider = jsondecode(file("${path.root}/../provider.json"))
  #account_id = local.provider["account_id"]
}

provider "aws" {
  region  = local.backend["region"]
  profile = local.backend["profile"]

  assume_role {
    role_arn     = local.provider["role_arn"]
    session_name = local.provider["session_name"]
  }

  default_tags {
    tags = {
      ManagedBy = "Terraform"
      Project   = "Network-test"
    }
  }
}