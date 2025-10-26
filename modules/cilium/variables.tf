variable "cilium_version" {
  type    = string
  default = "1.16.5"
  validation {
    condition     = can(regex("^\\d+(\\.\\d+)+", var.cilium_version))
    error_message = "Must be a version number."
  }
}

variable "kubernetes_version" {
  type    = string
  default = "1.31.3"
  validation {
    condition     = can(regex("^\\d+(\\.\\d+)+", var.kubernetes_version))
    error_message = "Must be a version number."
  }
}

variable "kvm_subnet" {
  description = "The subnet for the KVM network"
  type        = string
  default     = "172.16.16"
}

variable "kvm_cidr" {
  description = "The CIDR for the KVM network"
  type        = number
  default     = 24
}

variable "kubeprism_port" {
  description = "The port for kubePrism"
  type        = number
  default     = 7445
}

variable "cilium_namespace" {
  description = "Kubernetes namespace to install Cilium into"
  type        = string
  default     = "kube-system"
}
