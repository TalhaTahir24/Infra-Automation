terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.77.1" # or latest available
    }
  }
}
provider "proxmox" {
    endpoint = "https://10.203.250.1:8006/"
    api_token = "terraform@pve!provider=313c9adf-bac0-4cc7-9726-e652b8f34a92"
    insecure  = true
}