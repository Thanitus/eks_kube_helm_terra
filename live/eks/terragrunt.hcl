include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules/eks"
}

dependency "vpc" {
  config_path = "../vpc"
}

inputs = {
  cluster_name    = "lab-eks"
  cluster_version = "1.32"

  vpc_id     = dependency.vpc.outputs.vpc_id
  subnet_ids = dependency.vpc.outputs.private_subnets

  # Enable public API access
  cluster_endpoint_public_access        = "true"
  cluster_endpoint_public_access_cidrs  = ["122.2.107.103/32"]
  

  # Nodegroup defaults
node_groups = {
  lab-eks = {
    name             = "lab-eks-nodegroup"   # desired name (module will use as prefix)
    desired_capacity = 2
    min_size         = 1
    max_size         = 3
    instance_types   = ["t3.medium"]
    ami_type         = "AL2_x86_64"

    # Optional: tags for clarity
    tags = {
      "Name" = "lab-eks-nodegroup"
      "Environment" = "dev"
    }
  }
 }
}