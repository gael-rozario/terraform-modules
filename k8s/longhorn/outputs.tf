output "namespace" {
  description = "Namespace where Longhorn is deployed"
  value       = helm_release.longhorn.namespace
}

output "chart_version" {
  description = "Deployed Longhorn chart version"
  value       = helm_release.longhorn.version
}
