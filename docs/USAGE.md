# Usage Examples

## Basic Local Cluster

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name = "dev"
  install_disk = "/dev/vda"
}
```

## Production Cluster with Custom Resources

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name       = "production"
  talos_version      = "1.11.2"
  kubernetes_version = "1.34.1"

  # Control plane
  cp_count     = 3
  cp_vcpus     = 4
  cp_memory    = 8
  cp_disk_size = 50

  # Workers
  wk_count     = 5
  wk_vcpus     = 8
  wk_memory    = 16
  wk_disk_size = 100

  # Network
  kvm_subnet       = "192.168.100"
  kvm_network_type = "route"

  install_disk = "/dev/vda"
}
```

## Remote libvirt Host

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name = "remote"

  # Remote connection
  libvirt_local        = false
  libvirt_hostname     = "192.168.1.100"
  libvirt_ssh_key_name = "id_ed25519"
  libvirt_username     = "admin"

  install_disk = "/dev/vda"
}
```

## Control Plane Only Cluster

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name = "control-only"

  cp_count = 3
  wk_count = 0  # No workers

  install_disk = "/dev/vda"
}
```

## Custom Node Naming

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name = "prod"
  cp_suffix    = "master"  # prod-master01, prod-master02
  wk_suffix    = "node"    # prod-node01, prod-node02

  install_disk = "/dev/vda"
}
```

## Accessing the Cluster

```bash
# Extract configs
terraform output -raw talosconfig > talosconfig
terraform output -raw kubeconfig > kubeconfig

# Use talosctl
export TALOSCONFIG=$(pwd)/talosconfig
talosctl --nodes 192.168.100.10 version

# Use kubectl
export KUBECONFIG=$(pwd)/kubeconfig
kubectl get nodes
```
