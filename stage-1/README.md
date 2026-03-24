# Stage 1 — Managed Kubernetes (SKE)

In this stage, we provision a fully managed Kubernetes cluster using **STACKIT Kubernetes Engine (SKE)**.
This represents the modern starting point for many organizations: offloading the control plane management to a
cloud provider.

## Concepts
- **Managed Clusters:** The provider manages the control plane (API server, etcd, etc.). You only manage node pools and
your applications.
- **SKE:** STACKIT's managed Kubernetes offering, integrated into their cloud platform.

## Infrastructure Setup (Terraform)
1.  Initialize Terraform:
    ```bash
    cd terraform
    terraform init
    ```
2.  Configure your variables (e.g., in a `.tfvars` file or via env vars).
3.  Deploy the cluster:
    ```bash
    terraform apply
    ```
4.  Get your kubeconfig (check STACKIT CLI or Portal documentation).
    - **TODO:** Specific instructions for fetching kubeconfig via STACKIT CLI.

## App Deployment
1.  Apply the manifests:
    ```bash
    kubectl apply -f manifests/
    ```
2.  Verify:
    ```bash
    kubectl get pods -n hello-app
    kubectl get svc -n hello-app
    ```
3.  Access the app (e.g., via LoadBalancer IP):
    ```bash
    curl http://<LB_IP>
    ```

## Pros & Cons
- **Pros:** Low operational overhead, high availability of control plane, easy scaling.
- **Cons:** Less control over the control plane, provider lock-in (partially), cost.
