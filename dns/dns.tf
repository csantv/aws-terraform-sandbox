resource "aws_route53_zone" "main" {
  name    = "aws.cstv.dev"
  comment = "Expose sandbox services"

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_route53_record" "validation" {
  for_each = {
    for dvo in aws_acm_certificate.main["us-east-2"].domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    } if dvo.domain_name == aws_acm_certificate.main["us-east-2"].domain_name
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = aws_route53_zone.main.id
}

#import {
#  id = "Z00774923I992SPNP9IG7"
#  to = aws_route53_zone.main
#}