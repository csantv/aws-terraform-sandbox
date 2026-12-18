resource "aws_cloudfront_distribution" "main" {
  origin {
    domain_name = aws_s3_bucket.origin.bucket_regional_domain_name
    origin_id   = "S3Origin"
  }

  enabled = true
  is_ipv6_enabled = true
  default_root_object = "index.html"


}