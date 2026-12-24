# Health Checks & Google Cloud Probe IP Ranges

## Simple Explanation
A **Health Check** is like a **nurse checking each server's pulse every few seconds**:
- Google's health-check probe knocks on your VM's port `80` (e.g., `GET /`).
- If the VM answers `200 OK`, it is marked **Healthy** (green checkmark) and receives user traffic.
- If the VM stops responding or crashes, it is marked **Unhealthy** and the Load Balancer stops sending visitors there until it recovers!

> **Exam-critical IP ranges to memorize:** Google Cloud's centralized health-check probes come from **`130.211.0.0/22`** and **`35.191.0.0/16`**. You **must** create an ingress firewall rule allowing those two ranges to reach your backend VMs—otherwise your load balancer will think every healthy server is dead!

---

## Purpose
Guarantees users are only routed to working servers and enables Managed Instance Groups to detect and replace broken VMs automatically.

---

## What It Does
- **Legacy HTTP Health Check (`gcloud compute http-health-checks`):** Used by older Regional Target Pools (`basic-check` for `www-pool`).
- **Modern Health Check (`gcloud compute health-checks`):** Used by Backend Services on Application Load Balancers (`http-basic-check` on port `80`).
- **Requires matching firewall + VM tag:** Firewall rule `fw-allow-health-check` opens `tcp:80` from `130.211.0.0/22, 35.191.0.0/16` strictly to VMs wearing tag `allow-health-check`.

---

## How I Used It in My Labs
In **Challenge Lab `GSP313`**:
- Created `basic-check` for the `www-pool` Network Load Balancer and `http-basic-check` for `web-backend-service`.
- Created ingress firewall rule `fw-allow-health-check` allowing `130.211.0.0/22` and `35.191.0.0/16` on `tcp:80` for tag `allow-health-check`, turning both `lb-backend-group` VMs green and healthy.
