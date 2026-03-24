export KUBECONFIG=~/.kube/config:/path/cluster1:/path/cluster2
kubectl config view --flatten > ~/.kube/merged-config.yaml