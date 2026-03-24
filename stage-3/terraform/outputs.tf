output "cluster_ips" {
  value = {
    for k, v in stackit_server.cluster_nodes : k => v.network_interfaces[0] # TODO: update IP access
  }
}
