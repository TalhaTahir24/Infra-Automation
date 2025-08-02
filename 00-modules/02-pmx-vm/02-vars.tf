variable "name" {
  description = "Name of the VM"
  type        = string
}

variable "vm_id" {
  description = "The VM ID to assign to the VM."
  type        = number
}

variable "site" {
  description = "Site where the VM will be deployed."
  type        = string
}

variable "env" {
  description = "Environment where the VM will be deployed."
  type        = string
}

variable "size" {
  description = "Size of the VM (e.g., small, medium, large)."
  type        = string
  validation {
    condition = contains(["small", "medium", "large", "xlarge"], var.size)
    error_message = "Size must be one of 'small', 'medium', 'large', or 'xlarge'."
  }
}

variable "disk_interface" {
  description = "Disk interface type."
  type        = string
  default     = "scsi0"
}

variable "extra_disks" {
  description = "Whether to add extra disks."
  type        = bool
  default     = false
}

variable "extra_disk_size" {
  description = "Size of the extra disk in GB."
  type        = number
  default     = 100
}

variable "ipv4_address" {
  description = "IPv4 address for the VM."
  type        = string
}

variable "tag" {
  description = "Tag for the VM."
  type        = string
}