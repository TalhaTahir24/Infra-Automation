# 🌐 Proxmox VM Automation Module – Multi-Site, Multi-Env

## Overview
This Terraform module enables fast, consistent, and scalable creation of Proxmox VMs across multiple sites and environments. Designed for organizations managing several data centers or locations (e.g., JBY, RUH, OCI), it abstracts away repetitive configuration, allowing you to deploy VMs with a single, simple configuration block.

## Why This Module?
- **Multi-site support:** Easily manage VMs for different locations (sites) with one module.
- **Multi-environment:** Switch between dev, prod, and other environments with a variable.
- **Centralized network & size profiles:** All network bridges, gateways, and VM sizing are defined in one place for consistency and easy updates.
- **Rapid provisioning:** No more copy-paste or manual edits for each site or environment—just set your variables and go!

## Key Features
- 🏢 **Site-aware:** Supports JBY, RUH, OCI (add more as needed)
- 🏷️ **Tag-based network selection:** Choose between `srv`, `dmz`, `mon` for each env/site
- 🧩 **Size profiles:** Standardized VM sizes (small, medium, large, xlarge)
- 🔄 **Dynamic node and network assignment:** Node name, bridge, and gateway are auto-selected
- 💾 **Clone support:** Uses a default template VM for fast provisioning
- 📦 **Extra disk support:** Add additional disks as needed
- 🛡️ **Safe defaults:** Sensible defaults for datastore, clone VM, etc.

## How It Works
- All network and sizing logic is defined in `locals` at the top of the module.
- You provide `site`, `env`, and `tag` (e.g., `srv`, `dmz`, `mon`) as variables.
- The module automatically selects the right node, bridge, gateway, and VM size.
- You can override or extend profiles as your infrastructure grows.

## Example Usage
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
  extra_disk_size= "10G"
  disk_interface = "scsi"
}
```

## Variables
- `site`: Site/location (e.g., jby, ruh, oci)
- `env`: Environment (dev, prod)
- `tag`: Network tag (srv, dmz, mon)
- `size`: VM size profile
- `vm_id`: Proxmox VM ID
- `ipv4_address`: VM IP address
- `extra_disks`, `extra_disk_size`: (Optional) Add extra disks
- `disk_interface`: (Optional) Disk interface type

## How to Extend
- Add new sites, environments, or tags in the `locals` block.
- Update size profiles as your standards evolve.
- Add more logic for advanced VM customization as needed.

## Benefits
- 🚀 **Save time:** No more repetitive manual VM creation for each site/env
- 🛡️ **Consistency:** All VMs follow the same standards
- 🧑‍💻 **Easy to maintain:** Update one place, affect all deployments
- 🌍 **Scalable:** Add new sites or environments in seconds

---

**Created by automating real-world pain points in multi-site VM management.**

#Proxmox #Terraform #Automation #DevOps #Infrastructure #MultiSite #IaC
