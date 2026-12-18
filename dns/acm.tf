resource "aws_acm_certificate" "main" {
  for_each = toset(["us-east-1", "us-east-2"])
  region   = each.key

  domain_name               = "aws.cstv.dev"
  subject_alternative_names = ["*.aws.cstv.dev"]
  validation_method         = "DNS"
  key_algorithm             = "EC_secp384r1"

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "main" {
  for_each                = aws_acm_certificate.main
  certificate_arn         = each.value.arn
  region                  = each.value.region
  validation_record_fqdns = [for record in aws_route53_record.validation : record.fqdn]
}