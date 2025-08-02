module "jby_dev_fs" {
  source = "../00-modules/02-pmx-vm"
  site        = "jby" # Use site to determine configurations dynamically
  env         = "dev" # Specify the environment (e.g., dev, prod)
  tag         = "srv" # Add the required tag attribute
  count          = 3 # Specify the number of VMs to create
  name           = "jby-dev-fs-${count.index + 1}"
  vm_id          = 152021 + count.index
  size           = "small"
  extra_disks    = false
  ipv4_address   = "10.203.152.${21 + count.index}/24"
}