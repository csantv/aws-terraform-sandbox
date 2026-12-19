resource "aws_wafv2_web_acl" "main" {
  scope       = "CLOUDFRONT"
  name_prefix = "cloudfront-waf-"
  region      = "us-east-1"

  default_action {
    allow {}
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "cloudfront-waf"
    sampled_requests_enabled   = true
  }
}