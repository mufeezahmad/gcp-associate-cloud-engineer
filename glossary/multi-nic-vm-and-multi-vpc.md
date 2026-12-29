# Multi-VPC Isolation & Multi-NIC Compute Engine VMs

## Simple Explanation
In real companies, you never put **Development** and **Production** workloads in the same network—you build **two separate VPCs** (`griffin-dev-vpc` and `griffin-prod-vpc`) with non-overlapping IP ranges so a dev mistake cannot accidentally touch production.

A **Multi-NIC VM** is a single Compute Engine virtual machine with **two or more network cards (interfaces)**—each plugged into a different VPC! That lets one secure bastion host bridge the management subnets of both VPCs without peering the entire networks together.

> **Exam-critical rule:** On Google Cloud, each network interface (`--network-interface`) of a multi-NIC VM **must** attach to a **different VPC network** (in the same region), and the number of allowed NICs scales with the VM's vCPU count (an `e2-medium` supports 2 NICs).

---

## Purpose
Maintains strict network isolation between environments (dev vs. prod) while giving operations engineers a single controlled management jump box across both VPCs.

---

## What It Does
- Separates CIDR blocks cleanly (e.g., Dev: `192.168.16.0/20` & `192.168.32.0/20`; Prod: `192.168.48.0/20` & `192.168.64.0/20`).
- Attaches `nic0` to `griffin-dev-mgmt` and `nic1` to `griffin-prod-mgmt` at VM creation time (NICs cannot be added or removed after creation).
- Respects each VPC's independent firewall rules.

---

## How I Used It in My Labs
In **Challenge Lab `GSP321`**:
- Created custom-mode VPCs `griffin-dev-vpc` and `griffin-prod-vpc` with two non-overlapping `/20` subnets each in `us-central1`.
- Deployed `griffin-bastion` (`e2-medium`, `us-central1-f`) with two `--network-interface` flags bridging `griffin-dev-mgmt` and `griffin-prod-mgmt`.
