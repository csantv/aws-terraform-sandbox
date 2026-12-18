resource "aws_route53_zone" "main" {
  name    = "aws.cstv.dev"
  comment = "Expose sandbox services"

  lifecycle {
    prevent_destroy = true
  }
}

#import {
#  id = "Z00774923I992SPNP9IG7"
#  to = aws_route53_zone.main
#}