resource "stackit_server" "cluster_nodes" {
  for_each = toset(["cluster-a", "cluster-b"])

  project_id   = var.project_id
  name         = "kubecon-${each.key}-node"
  machine_type = var.machine_type

  boot_volume = {
    source_id   = var.image_id
    source_type = "image"
    size        = 40
  }

  network_interfaces = [
    {
      network_id = var.network_id
    }
  ]
}
