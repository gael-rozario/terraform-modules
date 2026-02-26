output "namespace" {
  description = "Namespace where MetalLB is deployed"
  value       = helm_release.metallb.namespace
}

output "chart_version" {
  description = "Deployed MetalLB chart version"
  value       = helm_release.metallb.version
}
