variable "chart_version" {
  description = "Longhorn Helm chart version"
  type        = string
  default     = "1.7.2"
}

variable "namespace" {
  description = "Namespace to deploy Longhorn into"
  type        = string
  default     = "longhorn-system"
}
