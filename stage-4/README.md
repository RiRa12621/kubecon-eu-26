# Stage 5 — Hosted Control Planes (Gardener)

This stage is a placeholder for future work and manual demonstration during the tutorial.

## Concepts
- **Hosted Control Planes:** Moving the Kubernetes control plane into another Kubernetes cluster. This treats clusters as managed resources (CRDs).
- **Gardener:** An open-source project that manages Kubernetes clusters at scale across multiple providers, using the "Kubernetes on Kubernetes" (KCP) pattern.

## What's Next?
In a live session, we would demonstrate how Gardener can provision a cluster where the control plane is just a set of pods in a seed cluster. This provides:
- Extreme scalability.
- Standardized cluster management across any cloud.
- Advanced lifecycle management.

*Note: This stage is intentionally incomplete in this repository as Gardener setup is typically handled via a central management cluster.*
