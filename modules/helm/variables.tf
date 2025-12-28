variable "cluster_name" {
  type = string
}

variable "cluster_endpoint" {
  type = string
}

variable "cluster_ca_certificate_authority" {
  type = string
}

variable "namespace" {
  type    = string
  default = "helm-demo"
}


variable "region" {
  type = string
}

provider "aws" {
  region = var.region
}