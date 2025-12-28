include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "/home/thaniteus/eks_kube_helm_terra/modules/vpc"
}

inputs = {
  name = "lab-vpc"
  cidr = "10.0.0.0/16"

  azs = [
    "ap-southeast-2a",
    "ap-southeast-2b",
    "ap-southeast-2c"
  ]

  # 1 public subnet
  public_subnets = [
    "10.0.10.0/24"
  ]

  # 3 private subnets
  private_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.3.0/24"
  ]

  enable_nat_gateway = true
  single_nat_gateway = true
}
