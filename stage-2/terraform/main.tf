resource "stackit_server" "control_plane" {
  project_id   = var.project_id
  name         = var.server_name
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
