resource "aws_route53_record" "cloudfront" {
  for_each = aws_cloudfront_distribution.main.aliases
  zone_id  = local.zone_id
  name     = each.value
  type     = "A"

  alias {
    name                   = aws_cloudfront_distribution.main.domain_name
    zone_id                = aws_cloudfront_distribution.main.hosted_zone_id
    evaluate_target_health = false
  }
}