# Bastion Host (Jump Box)

## Simple Explanation
A **Bastion Host** (also called a **Jump Box**) is a single, tightly locked-down "security checkpoint" computer inside your cloud network.

Instead of letting administrators SSH directly into every web server or database from the internet, they:
1. First log into the **Bastion Host** (the single controlled entry point).
2. Then "hop" (SSH) privately from the Bastion Host over internal IPs to the target server (like `juice-shop`).

> **Real-world analogy:** A bank vault doesn't put outside doors on every safe deposit box—everyone enters through one guarded front checkpoint first, then walks inside to the vault.

---

## Purpose
Drastically shrinks your **attack surface**. Instead of exposing SSH (`port 22`) on dozens of servers to the public internet, you lock SSH down to one monitored gateway—and in Google Cloud, you can even remove the bastion's **external IP address** completely by pairing it with **IAP**.

---

## What It Does
- Lives inside a dedicated management subnet (e.g., `acme-mgmt-subnet`, `192.168.10.0/24`).
- Has **no public/external IP address** so internet scanners cannot even see or reach it directly.
- Acts as the only source allowed to SSH into internal application servers (`juice-shop` at `192.168.11.2`).

---

## How I Used It in My Labs
In **Challenge Lab `GSP322`**:
- Confirmed `bastion` (`e2-micro`, `us-east4-c`, internal IP `192.168.10.2`) had **no external IP** and started it via `gcloud compute instances start bastion --zone=us-east4-c`.
- Tunneled into `bastion` via IAP, and then hopped privately from `bastion` into `juice-shop` using `--internal-ip`.
