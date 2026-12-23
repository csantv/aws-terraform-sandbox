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

  vpc_cidr = "10.0.0.0/20"
  subnet_cidrs = {
    public = {
      "use2-az1" = "10.0.0.0/24"
      "use2-az2" = "10.0.1.0/24"
      "use2-az3" = "10.0.2.0/24"
    }
    private = {
      "use2-az1" = "10.0.3.0/24"
      "use2-az2" = "10.0.4.0/24"
      "use2-az3" = "10.0.5.0/24"
    }
    isolated = {
      "use2-az1" = "10.0.6.0/24"
      "use2-az2" = "10.0.7.0/24"
      "use2-az3" = "10.0.8.0/24"
    }
  }
}