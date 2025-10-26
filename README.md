# terraform-libvirt-talos

Terraform module for deploying Talos Linux Kubernetes clusters on libvirt/KVM.

## Quick Start

```hcl
module "talos_cluster" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name       = "production"
  talos_version      = "1.11.2"
  kubernetes_version = "1.34.1"

  cp_count = 3
  wk_count = 2

  kvm_subnet = "192.168.100"
  install_disk = "/dev/vda"
}
```

## Features

- **Automated cluster deployment** - Control plane and worker nodes
- **VM naming** - Nodes named with 2-digit format: `cluster-cp01`, `cluster-wk01`
- **Cilium CNI** - Optional automated install or prep-only mode
- **Flexible networking** - NAT, route, or bridge modes
- **Customizable resources** - vCPUs, memory, disk per node type

## Cilium Options

- `install_cilium = true` - Prepares Talos config and installs Cilium via Helm
- `cilium_prep_only = true` - Only prepares Talos config (manual install)

## Documentation

- [Usage Examples](docs/USAGE.md)
- [Cilium Configuration](docs/CILIUM.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## Requirements

- Terraform >= 1.10.4
- libvirt/KVM host (local or remote SSH)
- Talos ISO in `/var/lib/libvirt/images/metal-amd64.iso`

## Outputs

- `talosconfig` - Talos configuration for cluster management
- `kubeconfig` - Kubernetes configuration for kubectl

---

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_helm"></a> [helm](#requirement\_helm) | >= 2.12.1 |
| <a name="requirement_libvirt"></a> [libvirt](#requirement\_libvirt) | >= 0.8.1 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.6.3 |
| <a name="requirement_talos"></a> [talos](#requirement\_talos) | >= 0.7.0 |
| <a name="requirement_tls"></a> [tls](#requirement\_tls) | >= 4.0.6 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_libvirt"></a> [libvirt](#provider\_libvirt) | >= 0.8.1 |
| <a name="provider_talos"></a> [talos](#provider\_talos) | >= 0.7.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_cilium"></a> [cilium](#module\_cilium) | ./modules/cilium | n/a |

## Resources

| Name | Type |
|------|------|
| [libvirt_domain.cp](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/domain) | resource |
| [libvirt_domain.wk](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/domain) | resource |
| [libvirt_network.kvm_network](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/network) | resource |
| [libvirt_volume.cp](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/volume) | resource |
| [libvirt_volume.wk](https://registry.terraform.io/providers/dmacvicar/libvirt/latest/docs/resources/volume) | resource |
| [talos_cluster_kubeconfig.this](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/resources/cluster_kubeconfig) | resource |
| [talos_machine_bootstrap.this](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/resources/machine_bootstrap) | resource |
| [talos_machine_configuration_apply.controlplane](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/resources/machine_configuration_apply) | resource |
| [talos_machine_configuration_apply.worker](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/resources/machine_configuration_apply) | resource |
| [talos_machine_secrets.this](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/resources/machine_secrets) | resource |
| [talos_client_configuration.this](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/data-sources/client_configuration) | data source |
| [talos_machine_configuration.controlplane](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/data-sources/machine_configuration) | data source |
| [talos_machine_configuration.worker](https://registry.terraform.io/providers/siderolabs/talos/latest/docs/data-sources/machine_configuration) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cilium_namespace"></a> [cilium\_namespace](#input\_cilium\_namespace) | Kubernetes namespace to install Cilium into | `string` | `"kube-system"` | no |
| <a name="input_cilium_prep_only"></a> [cilium\_prep\_only](#input\_cilium\_prep\_only) | Only prepare Talos config for Cilium without installing (for manual Cilium installation) | `bool` | `false` | no |
| <a name="input_cilium_version"></a> [cilium\_version](#input\_cilium\_version) | Version of Cilium to install | `string` | `"1.16.5"` | no |
| <a name="input_cluster_name"></a> [cluster\_name](#input\_cluster\_name) | Name of the Talos cluster | `string` | `"talos"` | no |
| <a name="input_config_patch_files"></a> [config\_patch\_files](#input\_config\_patch\_files) | Path to talos config path files that applies to all nodes | `list(string)` | `[]` | no |
| <a name="input_cp_count"></a> [cp\_count](#input\_cp\_count) | Number of control plane nodes | `number` | `3` | no |
| <a name="input_cp_disk_size"></a> [cp\_disk\_size](#input\_cp\_disk\_size) | Disk size in GB per control plane node | `number` | `20` | no |
| <a name="input_cp_first_ip"></a> [cp\_first\_ip](#input\_cp\_first\_ip) | The first IP address for the control plane nodes | `number` | `10` | no |
| <a name="input_cp_memory"></a> [cp\_memory](#input\_cp\_memory) | Memory in GB per control plane node | `number` | `2` | no |
| <a name="input_cp_suffix"></a> [cp\_suffix](#input\_cp\_suffix) | Suffix for control plane node names | `string` | `"cp"` | no |
| <a name="input_cp_vcpus"></a> [cp\_vcpus](#input\_cp\_vcpus) | Number of vCPUs per control plane node | `number` | `2` | no |
| <a name="input_install_cilium"></a> [install\_cilium](#input\_install\_cilium) | Install Cilium CNI via Helm (also prepares Talos config) | `bool` | `false` | no |
| <a name="input_install_disk"></a> [install\_disk](#input\_install\_disk) | Disk device to install Talos on | `string` | n/a | yes |
| <a name="input_iso_path"></a> [iso\_path](#input\_iso\_path) | The path to the Talos ISO | `string` | `"/var/lib/libvirt/images/metal-amd64.iso"` | no |
| <a name="input_kubeprism_port"></a> [kubeprism\_port](#input\_kubeprism\_port) | Port for Talos kubePrism (used by Cilium) | `number` | `7445` | no |
| <a name="input_kubernetes_version"></a> [kubernetes\_version](#input\_kubernetes\_version) | Version of Kubernetes to deploy | `string` | `"1.31.3"` | no |
| <a name="input_kvm_cidr"></a> [kvm\_cidr](#input\_kvm\_cidr) | KVM network CIDR prefix | `number` | `24` | no |
| <a name="input_kvm_network_type"></a> [kvm\_network\_type](#input\_kvm\_network\_type) | KVM network type (nat, route, bridge) | `string` | `"nat"` | no |
| <a name="input_kvm_subnet"></a> [kvm\_subnet](#input\_kvm\_subnet) | KVM network subnet (first three octets) | `string` | `"172.16.16"` | no |
| <a name="input_libvirt_hostname"></a> [libvirt\_hostname](#input\_libvirt\_hostname) | Hostname for the libvirt SSH connection (required when libvirt\_local is false) | `string` | `null` | no |
| <a name="input_libvirt_local"></a> [libvirt\_local](#input\_libvirt\_local) | Use local libvirt connection instead of SSH | `bool` | `true` | no |
| <a name="input_libvirt_ssh_key_name"></a> [libvirt\_ssh\_key\_name](#input\_libvirt\_ssh\_key\_name) | Name of the SSH private key for the libvirt connection (required when libvirt\_local is false) | `string` | `null` | no |
| <a name="input_libvirt_username"></a> [libvirt\_username](#input\_libvirt\_username) | Username for the libvirt SSH connection and building out home paths | `string` | `"root"` | no |
| <a name="input_talos_factory_hash"></a> [talos\_factory\_hash](#input\_talos\_factory\_hash) | talos factory hash | `string` | `"dc7b152cb3ea99b821fcb7340ce7168313ce393d663740b791c36f6e95fc8586"` | no |
| <a name="input_talos_factory_installer_base_url"></a> [talos\_factory\_installer\_base\_url](#input\_talos\_factory\_installer\_base\_url) | talos factory image base url | `string` | `"factory.talos.dev/installer/"` | no |
| <a name="input_talos_version"></a> [talos\_version](#input\_talos\_version) | Version of Talos to deploy | `string` | `"1.9.1"` | no |
| <a name="input_wk_count"></a> [wk\_count](#input\_wk\_count) | Number of worker nodes | `number` | `2` | no |
| <a name="input_wk_disk_size"></a> [wk\_disk\_size](#input\_wk\_disk\_size) | Disk size in GB per worker node | `number` | `20` | no |
| <a name="input_wk_first_ip"></a> [wk\_first\_ip](#input\_wk\_first\_ip) | The first IP address for the worker nodes | `number` | `20` | no |
| <a name="input_wk_memory"></a> [wk\_memory](#input\_wk\_memory) | Memory in GB per worker node | `number` | `2` | no |
| <a name="input_wk_suffix"></a> [wk\_suffix](#input\_wk\_suffix) | Suffix for worker node names | `string` | `"wk"` | no |
| <a name="input_wk_vcpus"></a> [wk\_vcpus](#input\_wk\_vcpus) | Number of vCPUs per worker node | `number` | `2` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_kubeconfig"></a> [kubeconfig](#output\_kubeconfig) | n/a |
| <a name="output_talosconfig"></a> [talosconfig](#output\_talosconfig) | n/a |
<!-- END_TF_DOCS -->
