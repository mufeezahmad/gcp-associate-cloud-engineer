# GKE Private Cluster (Private Nodes & Private Endpoint)

## Simple Explanation
A standard **Google Kubernetes Engine (GKE)** cluster runs your containerized apps on virtual machines called **nodes**, managed by a Google-hosted **control plane** (master).

In a **Private GKE Cluster**, you lock the entire cluster behind closed doors:
- **Private Nodes (`--enable-private-nodes`):** Worker VMs have **internal IP addresses only**—zero public IPs, so the public internet cannot directly reach them.
- **Private Endpoint (`--enable-private-endpoint`):** Even the Kubernetes API control plane's **public endpoint is completely disabled**. You can only talk to the cluster over an internal IP (like `172.16.0.2`) from inside your VPC.

> **Real-world analogy:** A private office campus with no public street address—workers (nodes) have no outside doors, and even the front reception desk (control plane) can only be reached from an internal company hallway.

---

## Purpose
Maximizes Kubernetes workload isolation and eliminates internet-facing attack surfaces for both worker nodes and the Kubernetes API server.

---

## What It Does
- Requires **VPC-native (IP Alias) networking** (`--enable-ip-alias`) so Pods and Services receive routable VPC secondary IP ranges.
- Allocates a dedicated **`/28` CIDR block** (e.g., `--master-ipv4-cidr=172.16.0.0/28`) for the Google-managed private control plane, peered privately to your VPC subnet.
- Pairs with a **least-privilege dedicated node Service Account** (instead of the overly broad Compute Engine default service account).

---

## How I Used It in My Labs
In **Challenge Lab `GSP342`**:
- Deployed zonal GKE Standard private cluster `orca-cluster-352` in `us-central1-f` inside `orca-build-vpc` / `orca-build-subnet` with `--enable-ip-alias`, `--enable-private-nodes`, `--enable-private-endpoint`, `--master-ipv4-cidr=172.16.0.0/28`, and dedicated node SA `orca-private-cluster-262-sa`.
- Verified the private control plane endpoint (`172.16.0.2`) and `Running` status in the Google Cloud Console.
