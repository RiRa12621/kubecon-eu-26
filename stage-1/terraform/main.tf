resource "stackit_ske_cluster" "example" {
  project_id = var.project_id
  name       = var.cluster_name
  node_pools = [
    {
      name               = var.node_pool_name
      machine_type       = var.machine_type
      minimum            = var.node_count_min
      maximum            = var.node_count_max
      availability_zones = var.availability_zones
    }
  ]
}
