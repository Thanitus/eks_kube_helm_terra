output "apache_service_lb" {
  value = kubernetes_service.apache_alb.status[0].load_balancer[0].ingress[0].hostname
}

output "namespace_name" {
  value = var.namespace
}
