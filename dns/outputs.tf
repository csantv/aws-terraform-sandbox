output "hosted_zone_id" {
  value = aws_route53_zone.main.zone_id
}

output "hosted_zone_name" {
  value = aws_route53_zone.main.name
}

output "hosted_zone_arn" {
  value = aws_route53_zone.main.arn
}

output "certificate_arns" {
  value = {
    for region, cert in aws_acm_certificate.main :
    region => cert.arn
  }
}