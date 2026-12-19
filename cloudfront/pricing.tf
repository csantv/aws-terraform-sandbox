resource "aws_pricingplanmanager_subscription" "main" {
  plan_family = "CloudFront"
  plan_tier   = "FREE"
  resource_arns = [
    aws_cloudfront_distribution.main.arn,
    aws_wafv2_web_acl.main.arn,
    local.zone_arn
  ]
}