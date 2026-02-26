variable "namespace" {
  description = "Namespace where MetalLB is deployed"
  type        = string
  default     = "metallb-system"
}

variable "ip_address_pool" {
  description = "IP address range for MetalLB to allocate (e.g. 192.168.0.240-192.168.0.250)"
  type        = string
}
