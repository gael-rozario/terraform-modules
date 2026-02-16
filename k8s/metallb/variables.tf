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

variable "ip_address_pool" {
  description = "IP address range for MetalLB to allocate (e.g. 192.168.0.240-192.168.0.250)"
  type        = string
}
