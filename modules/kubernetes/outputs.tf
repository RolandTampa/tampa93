output "namespace" {
  description = "Kubernetes namespace name"
  value       = kubernetes_namespace.this.metadata[0].name
}

output "deployment_name" {
  description = "Name of the Kubernetes Deployment"
  value       = kubernetes_deployment.app.metadata[0].name
}

output "internal_service_name" {
  description = "Name of the ClusterIP service"
  value       = kubernetes_service.internal.metadata[0].name
}

output "load_balancer_hostname" {
  description = "DNS hostname of the external NLB (available after EKS provisions the load balancer)"
  value       = kubernetes_service.external.status[0].load_balancer[0].ingress[0].hostname
}
