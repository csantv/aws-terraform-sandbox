# noinspection HILUnresolvedReference
locals {
  dns             = data.terraform_remote_state.dns.outputs
  zone_name       = local.dns.hosted_zone_name
  zone_id         = local.dns.hosted_zone_id
  zone_arn        = local.dns.hosted_zone_arn
  certificate_arn = local.dns.certificate_arns["us-east-1"]
  s3_origin_id    = "S3Origin"

  managed_rules = {
    AWSManagedRulesAmazonIpReputationList = {
      priority = 0
      name     = "amr-ip-reputation"
    }
    AWSManagedRulesCommonRuleSet = {
      priority = 1
      name     = "amr-common-rules"
    }
    AWSManagedRulesKnownBadInputsRuleSet = {
      priority = 2
      name     = "amr-known-bad-inputs"
    }
  }
}