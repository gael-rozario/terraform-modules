variable "chart_version" {
  description = "MetalLB Helm chart version"
  type        = string
  default     = "0.14.9"
}

variable "namespace" {
  description = "Namespace to deploy MetalLB into"
  type        = string
  default     = "metallb-system"
}
