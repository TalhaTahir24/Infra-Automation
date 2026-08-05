# Proxmox VM automation module

Terraform module for creating Proxmox VMs across multiple sites and environments. Network bridges, gateways, and VM sizing are defined once in the module, so a VM is described by a short block instead of repeated boilerplate.

## Why it exists

Managing VMs per site meant copy-pasting the same resource blocks with different node, bridge, and gateway values. This module centralizes those per-site details in `locals` and exposes them through a small variable set (`site`, `env`, `tag`).

## Structure

```
00-modules/
  02-pmx-vm/     the module: node/bridge/gateway/size selection
01-global/       global environment config
02-dev/          dev environment usage
```

## Example

```hcl
module "pmx_vm" {
  source = "../00-modules/02-pmx-vm"

  name           = "dev-vm"
  site           = "jby"      # jby, ruh, oci
  env            = "dev"      # dev, prod
  tag            = "srv"      # srv, dmz, mon
  vm_id          = 1001
  size           = "small"    # small, medium, large, xlarge
  ipv4_address   = "10.203.151.101"
  extra_disks    = false
  extra_disk_size = "10G"
  disk_interface = "scsi"
}
```

## Variables

| Variable | Purpose |
|----------|---------|
| `site` | Site/location (jby, ruh, oci) |
| `env` | Environment (dev, prod) |
| `tag` | Network tag (srv, dmz, mon) |
| `size` | VM size profile |
| `vm_id` | Proxmox VM ID |
| `ipv4_address` | VM IP address |
| `extra_disks`, `extra_disk_size` | Optional extra disks |
| `disk_interface` | Optional disk interface type |

## Extending

- Add sites, environments, or tags in the `locals` block.
- Adjust size profiles as your standards change.
- The module picks node, bridge, gateway, and size automatically; override per-usage where needed.
