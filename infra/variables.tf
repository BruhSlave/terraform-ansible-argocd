variable "folder_id" {
  description = "YC folder id"
  type        = string
}

variable "cloud_id" {
  description = "YC cloud id"
  type        = string
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "cores" {
  type    = number
  default = 2
}

variable "memory" {
  type    = number
  default = 4
}

variable "disk_size" {
  type    = number
  default = 20
}

variable "image_id" {
  type    = string
  default = "ubuntu-2204-lts"
}

variable "disk_type" {
  type    = string
  default = "network-hdd"
}

variable "ssh_public_key" {
  description = "Public SSH key for dev VM"
  type        = string
}
