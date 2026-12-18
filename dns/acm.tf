resource "aws_acm_certificate" "main" {
  region = "us-east-2"
  domain_name = "aws.cstv.dev"
  subject_alternative_names = ["*.aws.cstv.dev"]
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "main" {
  certificate_arn = aws_acm_certificate.main.arn
  validation_record_fqdns = [for record in aws_route53_record.validation : record.fqdn]
}