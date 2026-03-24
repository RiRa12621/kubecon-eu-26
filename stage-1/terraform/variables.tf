variable "project_id" {
  type        = string
  description = "The STACKIT project ID"
}

variable "region" {
  type        = string
  default     = "eu01"
  description = "The STACKIT region"
}

variable "cluster_name" {
  type        = string
  default     = "kubecon-ske-cluster"
  description = "Name of the SKE cluster"
}

variable "node_pool_name" {
  type    = string
  default = "default-pool"
}

variable "machine_type" {
  type    = string
  default = "b1.2"
}

variable "node_count_min" {
  type    = number
  default = 1
}

variable "node_count_max" {
  type    = number
  default = 3
}

variable "availability_zones" {
  type    = list(string)
  default = ["eu01-1"]
}
