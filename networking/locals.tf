locals {
  availability_zones = slice(
    sort(data.aws_availability_zones.available.names),
    0,
    var.az_count
  )

  az_map = {
    for index, az in local.availability_zones :
    az => index
  }

  use_nat_gw  = var.nat_mode == "nat_gw"
  use_fck_nat = var.nat_mode == "fck_nat"
}