variable "project_id" {
  type        = string
  description = "The STACKIT project ID"
}

variable "machine_type" {
  type    = string
  default = "b1.2"
}

variable "image_id" {
  type        = string
  description = "The ID of the Ubuntu image"
}

variable "network_id" {
  type = string
}
