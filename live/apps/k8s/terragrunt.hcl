include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../modules/k8s"
}

dependency "eks" {
  config_path = "../../eks"


  mock_outputs = {
    cluster_name                     = "mock"
    cluster_endpoint                 = "https://mock"
    cluster_certificate_authority_data = "mock"
  }
}

inputs = {
  cluster_name                      = dependency.eks.outputs.cluster_name
  cluster_endpoint                  = dependency.eks.outputs.cluster_endpoint
  cluster_ca_certificate_authority  = dependency.eks.outputs.cluster_certificate_authority_data
}