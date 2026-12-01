variable "instance_network_external_id" {
  type        = string
  default     = ""
}

variable "instance_network_external_name" {
  type    = string
  default = ""
}

variable "instance_name" {
  type    = string
}

variable "instance_image_id" {
  type    = string
  default = "a86e7c97-8a0e-4f5b-847c-9b78f9f4b8f2"
}

variable "instance_flavor_name" {
  type    = string
  default = "a1-ram2-disk20-perf1"
}

variable "instance_security_groups" {
  type    = list(any)
  default = ["default"]
}

variable "instance_keypair" {
  type    = string
}

variable "instance_ssh_key" {
  type    = string
}

variable "metadatas" {
  type = map(string)
  default = {
    "environment" = "dev"
  }
}

variable "instance_network_internal" {
  type    = string
}

variable "instance_count" {
  type    = number
  default = 1
}

variable "public_floating_ip" {
  type    = bool
  default = false
}

variable "public_floating_ip_fixed" {
  type    = string
  default = ""
}

variable "instance_internal_fixed_ip" {
  type = string
  default = ""
}

variable "instance_volumes_count" {
  type    = number
  default = 0
}

variable "instance_volumes_size" {
  type    = number
  default = 10
}

variable "instance_volumes_type" {
  type    = string
  default = "CEPH_1_perf1"
}

variable "instance_default_user" {
  type    = string
}