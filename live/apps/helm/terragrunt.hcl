include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../modules/helm"
}

dependency "eks" {
  config_path = "../../eks"
}

inputs = {
  cluster_name                   = dependency.eks.outputs.cluster_name
  cluster_endpoint               = dependency.eks.outputs.cluster_endpoint
  cluster_ca_certificate_authority = dependency.eks.outputs.cluster_certificate_authority_data
  namespace                      = "helm-demo"
  region                         = "ap-southeast-2"
}
