locals {
  availability_zones = slice(
    data.aws_availability_zones.available.names,
    0,
    var.az_count
  )

  az_map = {
    for index, az in local.availability_zones :
    az => index
  }
}