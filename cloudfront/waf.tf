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

  lifecycle {
    ignore_changes = [rule]
  }
}

resource "aws_wafv2_web_acl_rule" "aws" {
  for_each = local.managed_rules

  name        = each.value.name
  priority    = each.value.priority
  web_acl_arn = aws_wafv2_web_acl.main.arn
  region      = "us-east-1"

  override_action {
    none {}
  }

  statement {
    managed_rule_group_statement {
      name        = each.key
      vendor_name = "AWS"
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = each.value.name
    sampled_requests_enabled   = true
  }
}