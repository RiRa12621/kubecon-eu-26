output "cluster_name" {
  value = stackit_ske_cluster.example.name
}

# TODO: Add output for kubeconfig if supported by the provider directly
# Or instructions on how to obtain it via STACKIT CLI
