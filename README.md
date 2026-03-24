# The 5 Stages of Kubernetes

A hands-on tutorial for KubeCon EU 2026 demonstrating the evolution of Kubernetes management.

## Overview
This tutorial follows the journey of managing a Kubernetes environment, starting from a single managed cluster and evolving into a sophisticated multi-cluster federation. Throughout all 5 stages, we deploy the same simple Go application (`hello-app`) to demonstrate how the delivery experience remains consistent while the underlying infrastructure changes.

## Prerequisites
To follow this tutorial, you will need:
- **Terraform:** To provision cloud infrastructure.
- **Ansible:** To configure self-managed clusters.
- **kubectl:** To interact with Kubernetes.
- **docker:** To build and push the `hello-app` image (optional, pre-built images are used).
- **STACKIT Account:** Access to STACKIT for stage 1 (SKE).

## The 5 Stages

### 1. Managed Kubernetes (SKE)
Using STACKIT Kubernetes Engine (SKE) to provision a fully managed cluster. This is the entry point for most teams, focusing on the application rather than the control plane.

### 2. Self-Managed Cluster
Transitioning to a self-managed cluster using Terraform to create a VM and Ansible to bootstrap Kubernetes with `kubeadm`. Demonstrates the complexity of maintaining the control plane.

### 3. Multi-Cluster
Scaling to two independent self-managed clusters. Demonstrates the operational overhead of managing multiple environments and the need for consistency.

### 4. Federation (GitOps Style)
Moving towards a "declare once, apply to many" model. Using a GitOps-friendly structure to manage deployments across multiple clusters without a shared control plane.

### 5. Hosted Control Planes (Gardener)
A look at the future: Hosted control planes using Gardener. *Note: This stage is a placeholder for manual demonstration.*

## The App
The `./hello-app` is a simple Go server that returns JSON with its hostname, stage, and version. It serves as our constant throughout the evolution.
