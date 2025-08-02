locals {
  size_profiles = {
    small = {cpu     = 1, memory  = 1024, disk    = 5}
    medium = {cpu     = 2, memory  = 2048, disk    = 8}
    large = {cpu     = 2, memory  = 4096, disk    = 10}
    xlarge = {cpu     = 4, memory  = 8192, disk    = 25}
}
  network_config = {
    jby = {
      dev = {
        srv = {bridge = "V151", gateway = "10.203.151.1"}
        dmz = {bridge = "V152", gateway = "10.203.152.1"}
        mon = {bridge = "V153", gateway = "10.203.153.1"}
      }
      prod = {
        srv = {bridge = "V51", gateway = "10.203.51.1"}
        dmz = {bridge = "V52", gateway = "10.203.52.1"}
        mon = {bridge = "V53", gateway = "10.203.53.1"}
      }
    } 
    oci = {
      dev = {
        srv = {bridge = "V151", gateway = "10.204.151.1"}
        dmz = {bridge = "V152", gateway = "10.204.152.1"}
        mon = {bridge = "V153", gateway = "10.204.153.1"}
      }
      prod = {
        srv = {bridge = "V51", gateway = "10.204.51.1"}
        dmz = {bridge = "V52", gateway = "10.204.52.1"}
        mon = {bridge = "V53", gateway = "10.204.53.1"}
      }
    }
    ruh = {
      dev = {
        srv = {bridge = "V151", gateway = "10.202.151.1"}
        dmz = {bridge = "V152", gateway = "10.202.152.1"}
        mon = {bridge = "V153", gateway = "10.202.153.1"}
      }
      prod = {
        srv = {bridge = "V51", gateway = "10.202.51.1"}
        dmz = {bridge = "V52", gateway = "10.202.52.1"}
        mon = {bridge = "V53", gateway = "10.202.53.1"}
      }
    }
}
  selected_network = local.network_config[var.site][var.env][var.tag]
  default_clone_vmid = 2404
  default_darastore_id = "local-lvm"
  node_name_map = {
    jby = "JBY-PROD-PMX-01"
    ruh = "RUH-PROD-PMX-02"
    oci = "OCI-PROD-PMX-01"
  }
  selected_node_name = local.node_name_map[var.site]
}
resource "proxmox_virtual_environment_vm" "vm" {
  name      = var.name
  node_name = local.selected_node_name
  vm_id = var.vm_id

  clone {
    vm_id = local.default_clone_vmid
  }

  cpu {
    cores = local.size_profiles[var.size].cpu
  }

  memory {
    dedicated = local.size_profiles[var.size].memory
  }

  disk {
    datastore_id = local.default_darastore_id
    interface    = var.disk_interface
    size         = local.size_profiles[var.size].disk
  }

  dynamic "disk" {
    for_each = var.extra_disks ? [1] : []
    content {
      datastore_id = local.default_darastore_id
      interface    = "scsi1"
      ssd          = true
      size         = var.extra_disk_size
    }
  }

  initialization {
    ip_config {
      ipv4 {
        address = var.ipv4_address
        gateway = local.selected_network.gateway
      }
    }
  }

  network_device {
    bridge = local.selected_network.bridge
  }

  lifecycle {
    ignore_changes = [
      initialization[0].user_account
    ]
  }
}
