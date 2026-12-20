# noinspection HILUnresolvedReference
module "fck_nat" {
  source  = "RaJiska/fck-nat/aws"
  version = "1.6.1"

  name                          = "${local.networking.vpc_name}-fck-nat"
  vpc_id                        = local.networking.vpc_id
  subnet_id                     = values(local.networking.public_subnet_ids)[0]
  instance_type                 = "t9g.micro"
  ha_mode                       = false
  credit_specification          = "standard"
  additional_security_group_ids = [local.networking.ec2_instance_connect_access_sg_id]

  update_route_tables = true
  route_tables_ids    = local.networking.private_rtb_ids
  cloud_init_parts = [
    {
      content_type = "text/cloud-config"
      content = yamlencode({
        packages = [
          "ec2-instance-connect"
        ]
      })
    }
  ]
}