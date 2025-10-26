# Cilium Configuration

## Automatic Installation

Install Cilium automatically via Helm during cluster creation:

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name   = "prod"
  install_cilium = true
  cilium_version = "1.16.5"

  install_disk = "/dev/vda"
}
```

## Prep Only (Manual Install)

Prepare Talos config for Cilium without installing:

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name     = "prod"
  cilium_prep_only = true

  install_disk = "/dev/vda"
}
```

Then install Cilium manually:

```bash
helm repo add cilium https://helm.cilium.io/
helm install cilium cilium/cilium \
  --namespace kube-system \
  --set ipam.mode=kubernetes \
  --set kubeProxyReplacement=true \
  --set k8sServiceHost=localhost \
  --set k8sServicePort=7445
```

## Custom Configuration

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  cluster_name = "prod"

  # Cilium settings
  install_cilium   = true
  cilium_version   = "1.16.5"
  cilium_namespace = "kube-system"
  kubeprism_port   = 7445

  install_disk = "/dev/vda"
}
```

## What Gets Configured

When `install_cilium` or `cilium_prep_only` is enabled:

- **kubePrism** - Enabled on port 7445 for kube-apiserver access
- **CNI** - Set to "none" (Talos won't install default CNI)
- **kube-proxy** - Disabled (Cilium replaces it)
- **hostDNS** - Enabled with forwarding to host

## Helm Lifecycle

The Cilium Helm release uses:
```hcl
lifecycle {
  prevent_destroy = false
  ignore_changes  = all
}
```

This allows external management (e.g., FluxCD, ArgoCD) after initial deployment.

## Verification

```bash
kubectl get pods -n kube-system -l k8s-app=cilium
cilium status
```
