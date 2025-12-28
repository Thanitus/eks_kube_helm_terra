terraform {
  backend "s3" {}
}

terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.9.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.23"
    }
  }
}


provider "kubernetes" {
  host                   = var.cluster_endpoint
  cluster_ca_certificate = base64decode(var.cluster_ca_certificate_authority)
  token                  = data.aws_eks_cluster_auth.this.token
}

provider "helm" {
  kubernetes {
    host                   = var.cluster_endpoint
    cluster_ca_certificate = base64decode(var.cluster_ca_certificate_authority)
    token                  = data.aws_eks_cluster_auth.this.token
  }
}

data "aws_eks_cluster_auth" "this" {
  name = var.cluster_name
}


resource "kubernetes_namespace" "helm_demo" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_service" "apache_alb" {
  metadata {
    name      = "apache-service"
    namespace = var.namespace
    annotations = {
      "service.beta.kubernetes.io/aws-load-balancer-type" = "alb"
    }

  
  }

  spec {
    selector = {
      "app.kubernetes.io/name" = "apache"
    }

    port {
      port        = 80
      target_port = 80
    }

    type = "LoadBalancer"
  }

  depends_on = [kubernetes_namespace.helm_demo]
}

resource "helm_release" "apache" {
  name       = "apache"
  repository = "https://groundhog2k.github.io/helm-charts"
  chart      = "httpd"
  namespace  = var.namespace
  version    = "0.4.4"

  set {
    name  = "service.type"
    value = "ClusterIP" # ALB handled by separate Service
  }

  set {
    name  = "service.port"
    value = 80
  }

  depends_on = [kubernetes_namespace.helm_demo]
}