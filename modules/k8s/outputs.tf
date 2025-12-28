output "namespace_name" {
  description = "Name of the demo namespace"
  value       = kubernetes_namespace.demo.metadata[0].name
}

output "service_lb" {
  description = "Load balancer hostname of the demo service"
  value       = try(
    kubernetes_service.demo_service.status[0].load_balancer[0].ingress[0].hostname,
    "pending"
  )
}
