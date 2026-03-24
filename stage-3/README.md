# Stage 3 — Multi-cluster

In this stage, we scale our operations to manage two independent self-managed clusters. This highlights the challenges of maintaining consistency across multiple environments.

## Concepts
- **Multi-cluster:** Running multiple independent Kubernetes clusters. This is common for disaster recovery, data residency, or environment isolation (dev/staging/prod).
- **Operational Overhead:** Each cluster must be managed, upgraded, and monitored separately.

## Infrastructure Setup (Terraform)
1.  Initialize and apply Terraform:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  Terraform will provision two VMs (`cluster-a` and `cluster-b`).

## Cluster Bootstrapping (Ansible)
1.  Configure your inventory:
    - Edit `ansible/inventory.ini` and add IPs for both `cluster-a` and `cluster-b`.
2.  Run the playbook:
    ```bash
    cd ansible
    ansible-playbook -i inventory.ini playbook.yaml
    ```
3.  The playbook will bootstrap two completely independent clusters.

## App Deployment
1.  Fetch kubeconfigs for both clusters.
2.  Deploy to Cluster A:
    ```bash
    kubectl --kubeconfig=kubeconfig-a apply -f manifests/cluster-a/
    ```
3.  Deploy to Cluster B:
    ```bash
    kubectl --kubeconfig=kubeconfig-b apply -f manifests/cluster-b/
    ```

## Pros & Cons
- **Pros:** High availability (active/active or active/passive), isolation, reduced blast radius.
- **Cons:** Management complexity, configuration drift, resource duplication.
