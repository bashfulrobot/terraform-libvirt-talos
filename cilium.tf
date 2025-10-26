module "cilium" {
  source             = "./modules/cilium"
  count              = var.install_cilium ? 1 : 0
  kvm_subnet         = var.kvm_subnet
  kvm_cidr           = var.kvm_cidr
  cilium_version     = var.cilium_version
  kubernetes_version = var.kubernetes_version
  kubeprism_port     = var.kubeprism_port
  cilium_namespace   = var.cilium_namespace

  depends_on = [
    talos_machine_bootstrap.this,
    talos_cluster_kubeconfig.this,
  ]
}