# Stage 2 — Self-managed Cluster

In this stage, we move from a managed service to building our own cluster. We provision a single VM and use Ansible to bootstrap a Kubernetes control plane.

## Concepts
- **Self-Managed:** You are responsible for the control plane. This includes the API server, etcd, scheduler, and controller manager.
- **Kubeadm:** The standard tool for bootstrapping a Kubernetes cluster.

## Infrastructure Setup (Terraform)
1.  Initialize and apply Terraform:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  Note the public IP of the VM.

## Cluster Bootstrapping (Ansible)
1.  Configure your inventory:
    - Edit `ansible/inventory.ini` and add the public IP.
2.  Run the playbook:
    ```bash
    cd ansible
    ansible-playbook -i inventory.ini playbook.yaml
    ```
3.  The playbook will install all components and run `kubeadm init`.

## App Deployment
1.  Get the kubeconfig from the VM (usually in `~/.kube/config`).
2.  Apply the manifests:
    ```bash
    kubectl apply -f manifests/
    ```

## Pros & Cons
- **Pros:** Full control over cluster configuration, no provider dependencies for the control plane, learning experience.
- **Cons:** High operational burden, no managed HA, manual scaling, you manage upgrades.
