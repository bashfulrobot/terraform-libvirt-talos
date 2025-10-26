# Troubleshooting

## Permission Denied Errors

### Disk Images

**Error:**
```
Could not open '/var/lib/libvirt/images/cluster-cp01-disk': Permission denied
```

**Fix:**
```bash
sudo chown libvirt-qemu:kvm /var/lib/libvirt/images/*-disk
sudo chmod 644 /var/lib/libvirt/images/*-disk
```

### ISO File

**Error:**
```
Cannot access storage file '/var/lib/libvirt/images/metal-amd64.iso': No such file or directory
```

**Fix:**
```bash
# Download Talos ISO
sudo curl -L -o /var/lib/libvirt/images/metal-amd64.iso \
  "https://factory.talos.dev/image/dc7b152cb3ea99b821fcb7340ce7168313ce393d663740b791c36f6e95fc8586/v1.11.2/nocloud-amd64.iso"

# Fix permissions
sudo chown libvirt-qemu:kvm /var/lib/libvirt/images/metal-amd64.iso
sudo chmod 644 /var/lib/libvirt/images/metal-amd64.iso
```

## Network Issues

### No Route to Host

**Error:**
```
dial tcp 172.29.15.10:50000: connect: no route to host
```

**Cause:** VMs not booted or network not configured

**Fix:**
1. Check VMs are running: `virsh list --all`
2. Verify network exists: `virsh net-list --all`
3. Check firewall allows traffic to subnet

### Can't Reach Cluster Endpoint

**Fix:**
```bash
# Check cluster endpoint IP
terraform output

# Verify routing if using kvm_network_type = "route"
ip route | grep <kvm_subnet>
```

## Talos/Kubernetes Issues

### Bootstrap Timeout

**Error:**
```
Error bootstrapping node: rpc error: code = Unavailable
```

**Fix:**
1. Verify all control plane nodes are running
2. Check first CP node is reachable
3. Increase timeout if slow network/host

### Cilium Not Starting

**Diagnosis:**
```bash
kubectl get pods -n kube-system
kubectl logs -n kube-system -l k8s-app=cilium
```

**Common fixes:**
- Verify `kubePrism` port matches (default 7445)
- Check Talos config has CNI set to "none"
- Ensure kube-proxy is disabled

## State Issues

### State Lock

**Error:**
```
Error acquiring the state lock
```

**Fix:**
```bash
# If using local state
rm -f .terraform/terraform.tfstate.lock.info

# If using remote state, follow provider-specific unlock procedure
```

### Recreating Resources

**Fix:**
```bash
# Import existing resources if needed
terraform import 'module.talos.libvirt_domain.cp["cluster-cp01"]' cluster-cp01

# Or destroy and recreate
terraform destroy
terraform apply
```

## Module Issues

### Version Mismatch

**Error:**
```
no available releases match the given constraints
```

**Fix:**
Update provider versions in your calling module to match module requirements.

### ISO Path Issues

If using custom ISO location:

```hcl
module "talos" {
  source = "github.com/bashfulrobot/terraform-libvirt-talos"

  iso_path = "/custom/path/to/talos.iso"
  # ...
}
```

## Debugging

```bash
# Enable Terraform debug logging
export TF_LOG=DEBUG
terraform apply

# Check libvirt logs
sudo journalctl -u libvirtd -f

# Talos logs
talosctl --talosconfig=talosconfig \
  -n <node-ip> -e <node-ip> logs
```
