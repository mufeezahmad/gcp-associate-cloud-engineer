# Hands-On Google Cloud Labs

This folder documents each hands-on lab and challenge lab completed as part of the **Google Cloud Associate Cloud Engineer (ACE)** certification track.

Each lab folder includes:
- **Scenario & Objectives** (what problem needed to be solved)
- **Architecture Diagram** (how the GCP services connect)
- **Step-by-Step Solution** (Google Cloud Console UI steps and/or `gcloud` CLI commands)
- **Source Code / Scripts (`src/` or `scripts/`)** (functions, Bash scripts, or config files deployed)
- **Proof of Completion (`screenshots/`)** (verification screenshots & lab scores)

---

## Completed Labs

| Lab ID | Lab Title | Course / Skill Badge | Key GCP Services | Status |
| :--- | :--- | :--- | :--- | :--- |
| **GSP315** | [Set Up an App Dev Environment on Google Cloud: Challenge Lab](./gsp315-app-dev-environment-challenge/README.md) | Set Up an App Dev Environment on Google Cloud *(Week 2 ★)* | Cloud Storage, Pub/Sub, Cloud Run Functions (2nd Gen), Eventarc, IAM | Completed (Badge Earned) |
| **GSP322** | [Build a Secure Google Cloud Network: Challenge Lab](./gsp322-build-secure-gcp-network-challenge/README.md) | Build a Secure Google Cloud Network *(Intermediate)* | VPC, Subnets, Firewall Rules, Network Tags, IAP TCP Forwarding, Bastion Host, Compute Engine | Completed (Badge Earned + 5 Screenshots) |
| **GSP313** | [Implement Load Balancing on Compute Engine: Challenge Lab](./gsp313-implement-load-balancing-challenge/README.md) | Implementing Cloud Load Balancing for Compute Engine *(Week 1 ★)* | Compute Engine, Startup Scripts, Network LB (Target Pool), Global HTTP ALB, Instance Templates, MIGs, Health Checks | Completed (18 Screenshots) |
| **GSP342** | [Implement Cloud Security Fundamentals on Google Cloud: Challenge Lab](./gsp342-cloud-security-fundamentals-challenge/README.md) | Implement Cloud Security Fundamentals on Google Cloud *(Intermediate)* | IAM Custom Roles, Service Accounts, IAM Conditions, Private GKE Cluster, Master Authorized Networks, `kubectl` | Completed (Badge Earned + 13 Screenshots) |
| **GSP321** | [Develop Your Google Cloud Network: Challenge Lab](./gsp321-develop-google-cloud-network-challenge/README.md) | Develop Your Google Cloud Network *(Intermediate)* | Multi-VPC, Multi-NIC Bastion, Cloud SQL (MySQL) & Auth Proxy, GKE, K8s Secrets & PVC, Cloud Monitoring Uptime Checks, IAM | Completed (Badge Earned) |

---

## Template for Adding Future Labs

When completing a new lab, create a new subfolder using the naming convention:
`labs/<lab-id>-<short-lab-name>/`

Include:
1. `README.md` — Scenario, architecture, tasks, steps taken, CLI commands, and lessons learned.
2. `src/` or `scripts/` — Any code, automation scripts, YAML manifests, or Terraform files used.
3. `screenshots/` — Screenshots of deployed resources, logs, and the final `100/100` score / skill badge.
4. Update the table above and [`PROGRESS.md`](../PROGRESS.md), plus add any new GCP terms to [`glossary/`](../glossary/README.md).
