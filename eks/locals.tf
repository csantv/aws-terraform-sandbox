locals {
  networking = data.terraform_remote_state.networking.outputs

  cluster_name       = "eks-sandbox"
  kubernetes_version = "1.36"

  vpc_name = "eks-sandbox"
  vpc_cidr = "10.1.0.0/21"
  subnet_cidrs = {
    public = {
      "use2-az1" = "10.1.0.0/26"
      "use2-az2" = "10.1.0.64/26"
      "use2-az3" = "10.1.0.128/26"
    }
    control_plane = {
      "use2-az1" = "10.1.1.0/27"
      "use2-az2" = "10.1.1.32/27"
      "use2-az3" = "10.1.1.64/27"
    }
    private = {
      "use2-az1" = "10.1.2.0/23"
      "use2-az2" = "10.1.4.0/23"
      "use2-az3" = "10.1.6.0/23"
    }
  }
}