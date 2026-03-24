variable "project_id" {
  type        = string
  description = "The STACKIT project ID"
}

variable "server_name" {
  type    = string
  default = "kubecon-self-managed-node"
}

variable "machine_type" {
  type    = string
  default = "b1.2"
}

variable "image_id" {
  type        = string
  description = "The ID of the Ubuntu 22.04 or 24.04 image"
}

# TODO: Add networking variables (network_id, subnet_id)
variable "network_id" {
  type = string
}
