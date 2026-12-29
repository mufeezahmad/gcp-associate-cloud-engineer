# GKE Master Authorized Networks

## Simple Explanation
Even when a GKE cluster's control plane is private, you still don't want *every* VM in your VPC to be able to talk to the Kubernetes API server. **Master Authorized Networks** is an **explicit VIP guest list of IP CIDR ranges** allowed to reach the GKE control plane.

Anyone not on the list—even inside the same VPC—is blocked at the network layer before they can even attempt to authenticate!

> **Exam-critical detail:** Always use a **`/32` netmask** (e.g., `192.168.10.2/32`) when authorizing a single jumphost VM so that *only* that exact machine can talk to the control plane—not the entire subnet.

---

## Purpose
Adds defense-in-depth network access control around the Kubernetes API endpoint, restricting administrative `kubectl` traffic strictly to trusted management hosts or corporate VPN ranges.

---

## What It Does
- Enabled via `--enable-master-authorized-networks` and configured with `--master-authorized-networks=<CIDR>`.
- Rejects TCP connections to the Kubernetes API server from any source IP outside the authorized CIDR list.
- Works together with `--enable-private-endpoint` so management requires both **VPC-internal routing** AND **an explicitly authorized source IP**.

---

## How I Used It in My Labs
In **Challenge Lab `GSP342`**:
- Discovered the internal IP of `orca-jumphost` (`192.168.10.2` in `orca-mgmt-subnet`).
- Configured `--enable-master-authorized-networks --master-authorized-networks=192.168.10.2/32` on `orca-cluster-352`, ensuring only `orca-jumphost` could manage the private cluster.
