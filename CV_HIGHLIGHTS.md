# CV & LinkedIn Highlights — Google Cloud Associate Cloud Engineer

Use the sections below directly on your **CV / Resume**, **LinkedIn profile**, or during **technical interviews** to describe your hands-on Google Cloud work clearly and credibly.

---

## Resume Project Entries (Copy-Ready)

### 1. Multi-VPC Network, Cloud SQL, GKE WordPress & Cloud Monitoring | Google Cloud Platform (GCP)
*Hands-On Full-Stack Cloud Infrastructure Lab (`GSP321` — Intermediate Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Designed isolated custom development (`griffin-dev-vpc`) and production (`griffin-prod-vpc`) VPCs across four non-overlapping `/20` subnets in `us-central1`, bridged securely via a **dual-NIC Compute Engine bastion host** (`griffin-bastion`) with IAP SSH firewall rules.
- Provisioned a managed **Cloud SQL (MySQL 8.0)** instance (`griffin-dev-db`) and initialized the `wordpress` schema/user over an encrypted **Cloud SQL Auth Proxy** tunnel, then deployed a 2-node **GKE** cluster (`griffin-dev`, `e2-standard-4`) running WordPress with **Kubernetes Secrets**, a **PersistentVolumeClaim**, and a Cloud SQL Proxy sidecar behind a public `LoadBalancer` (`34.121.149.111`).
- Configured a global **Cloud Monitoring HTTP Uptime Check** (`griffin-wordpress-uptime`, verified `200 OK`) and delegated least-privilege **`roles/monitoring.editor`** access under conditional project IAM policies (`--condition=None`).

---

### 2. Least-Privilege IAM & Private GKE Cluster Hardening | Google Cloud Platform (GCP)
*Hands-On Cloud Security & Kubernetes Lab (`GSP342` — Intermediate Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Configured **least-privilege IAM** for a dedicated GKE node service account (`orca-private-cluster-262-sa`) by binding minimum Cloud Operations observability roles (`monitoring.viewer`, `monitoring.metricWriter`, `logging.logWriter`) and a **project-level custom IAM role** (`orca_storage_editor_157`) using `--condition=None` under conditional project IAM policies.
- Provisioned a **Private GKE Standard cluster** (`orca-cluster-352`) in a custom VPC (`orca-build-vpc` / `orca-build-subnet`, `us-central1-f`) with **private nodes**, **disabled public control plane endpoint** (`172.16.0.0/28`), **VPC-native IP aliasing**, and **Master Authorized Networks** restricted strictly to a `/32` management jumphost IP (`192.168.10.2/32`).
- Validated internal cluster administration from `orca-jumphost` using its scoped `roles/container.developer` service account, `gke-gcloud-auth-plugin`, and `get-credentials --internal-ip`, deploying and exposing a containerized workload (`hello-server`) via `kubectl`.

---

### 3. Multi-Tier Network (L4) & Global HTTP (L7) Load Balancing on GCP | Compute Engine
*Hands-On Cloud Infrastructure Lab (`GSP313`) — Associate Cloud Engineer Track* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Deployed and validated both a **Regional Passthrough Network Load Balancer (L4)** and a **Global External HTTP Application Load Balancer (L7)** on Google Cloud Compute Engine (`us-east4`) using **`gcloud` CLI** and **Cloud Console**.
- Automated provisioning of multi-VM Apache web fleets (`web1`–`web3`) and a **Managed Instance Group (`lb-backend-group`)** via immutable **Instance Templates**, Debian 12 images, and GCP Metadata Server startup scripts.
- Configured **Google Cloud health-check probe firewall rules** (`130.211.0.0/22`, `35.191.0.0/16` on `tcp/80`), regional & global **static external IPv4 addresses**, backend services, URL maps, target HTTP proxies, and forwarding rules, verifying live traffic distribution in the browser.

---

### 4. Zero-Trust VPC Network Hardening & IAP Bastion Architecture | Google Cloud Platform (GCP)
*Hands-On Cloud Security & Networking Lab (`GSP322` — Intermediate Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Audited and hardened a custom Google Cloud VPC (`acme-vpc`, `us-east4`) entirely via **`gcloud` CLI**, removing overly permissive TCP ingress rules (`open-access`) while maintaining default-deny egress controls.
- Implemented a **zero-trust bastion host architecture** with no public IP address, restricting administrative SSH (`tcp/22`) strictly to **Google Identity-Aware Proxy (IAP)** TCP forwarding (`35.235.240.0/20`) using targeted **VM network tags**.
- Segmented web and management traffic by exposing only public HTTP (`tcp/80`) to the application VM (`juice-shop`) and limiting internal SSH (`tcp/22`) exclusively to the management subnet CIDR (`192.168.10.0/24`), verifying end-to-end two-hop private access.

---

### 5. Event-Driven Serverless Media Processing Pipeline | Google Cloud Platform (GCP)
*Hands-On Cloud Engineering Lab (`GSP315` — Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Architected and deployed an **event-driven serverless image processing pipeline** on Google Cloud using **Cloud Storage**, **Cloud Run Functions (2nd Gen, Node.js 22)**, **Eventarc**, and **Cloud Pub/Sub** in the `us-east4` region.
- Configured automated **Cloud Storage object-finalized triggers** to process uploaded JPEG/PNG files with `sharp`, generating `64x64` thumbnails with built-in loop-prevention logic and publishing completion events to a **Pub/Sub** topic.
- Managed **IAM service agent permissions** and enforced least-privilege access by revoking stale project roles.

---

## Short Bullet Points (For a "Certifications / Training" Section)

- **Google Cloud Associate Cloud Engineer (In Progress — Get Certified Program):** Completed 5 hands-on GCP Challenge Labs (`GSP321` Multi-VPC/Cloud SQL/GKE/Monitoring, `GSP342` Cloud Security & Private GKE, `GSP313` Load Balancing, `GSP322` Secure Google Cloud Network, and `GSP315` App Dev Environment — earning 4 Skill Badges including 3 Intermediate badges) using **Cloud Shell (`gcloud` CLI)**, **`kubectl`**, and **Cloud Console**.
- Built and maintained a public GitHub portfolio (`github.com/mufeezahmad/gcp-associate-cloud-engineer`) with Mermaid architecture diagrams, reusable Bash/Node.js automation, verified proof screenshots, and 27 plain-English GCP concept guides.

---

## Technical Skills / ATS Keywords Earned So Far

- **Cloud Platform & Automation:** Google Cloud Platform (GCP), Google Cloud Console, Cloud Shell, `gcloud` CLI, `kubectl`, `gke-gcloud-auth-plugin`, Bash Automation, Startup Scripts, GCP Metadata Server
- **Databases, Observability & Multi-VPC:** Cloud SQL (MySQL 8.0), Cloud SQL Auth Proxy Sidecar, Multi-VPC Isolation, Dual-NIC Bastion Hosts, Kubernetes Secrets & PersistentVolumeClaims (PVCs), Cloud Monitoring Uptime Checks, Alerting Policies, `roles/monitoring.editor` Delegation
- **Kubernetes & Cloud Security:** Google Kubernetes Engine (GKE) Private Clusters, Private Nodes, Private Control Plane Endpoint (`172.16.0.0/28`), VPC-Native IP Aliasing, Master Authorized Networks (`/32`), Custom IAM Roles (`projects/<ID>/roles/...`), IAM Policy Conditions, Dedicated Least-Privilege Service Accounts, Kubernetes Deployments & LoadBalancer Services
- **Load Balancing & High Availability:** Regional Network Load Balancer (L4 Target Pools), Global External HTTP Application Load Balancer (L7), Managed Instance Groups (MIGs), Instance Templates, URL Maps, Target HTTP Proxies, Backend Services, Forwarding Rules, Health Checks (`130.211.0.0/22`, `35.191.0.0/16`), Regional & Global Static IPv4 Addresses
- **Networking & Security:** Custom VPC Networks, Subnets & CIDR (`192.168.10.0/24`), Ingress/Egress VPC Firewall Rules & Priority, VM Network Tags, Identity-Aware Proxy (IAP) TCP Forwarding (`35.235.240.0/20`), Private Bastion Host, Zero-Trust SSH, Google Cloud IAM (Least Privilege & Service Agents)
- **Compute, Storage & Serverless:** Compute Engine VMs (`e2-micro`, `e2-small`, `e2-medium`, Debian 12, Apache), Cloud Run Functions (2nd Gen, Node.js 22), Google Cloud Storage (Regional Buckets), Google Cloud Pub/Sub, Eventarc Triggers

---

## Interview Talking Points

### Q1: "How do you securely connect a GKE workload to Cloud SQL and monitor it in production?"
> *"In my `GSP321` lab, I deployed WordPress on a 2-node GKE cluster inside a custom `griffin-dev-vpc` subnet and connected it to a MySQL 8.0 Cloud SQL instance (`griffin-dev-db`) using the **Cloud SQL Auth Proxy sidecar pattern**. Database credentials and persistent files were decoupled via Kubernetes Secrets and a PersistentVolumeClaim, while the proxy authenticated via IAM (`cloud-sql-proxy` SA)—and in production I'd pair that with Workload Identity Federation for GKE to eliminate static JSON keys. After exposing the LoadBalancer, I configured a Cloud Monitoring HTTP Uptime Check (`200 OK`) and granted `roles/monitoring.editor` to a teammate so observability stays decoupled from cluster admin privileges."*

### Q2: "How do you harden a Google Kubernetes Engine (GKE) cluster according to Google Cloud security best practices?"
> *"In my `GSP342` lab, I hardened a GKE Standard cluster across both IAM and networking layers. First, instead of the broad Compute Engine default service account, I attached a dedicated node service account (`orca-private-cluster-262-sa`) bound strictly to the three minimum observability roles (`logging.logWriter`, `monitoring.metricWriter`, `monitoring.viewer`) plus a custom IAM role (`orca_storage_editor_157`) with only the five required Cloud Storage permissions. Second, I deployed it as a VPC-native private cluster inside `orca-build-vpc` with `--enable-private-nodes` and `--enable-private-endpoint` so neither nodes nor the control plane have public IPs. Finally, I locked Master Authorized Networks down to the `/32` internal IP of `orca-jumphost` (`192.168.10.2/32`) and deployed workloads via `kubectl` using `--internal-ip` and `gke-gcloud-auth-plugin`."*

### Q3: "When would you use a Network Load Balancer vs. an HTTP Application Load Balancer on GCP?"
> *"In my `GSP313` lab, I built both side-by-side. A Regional Passthrough Network Load Balancer operates at Layer 4 (TCP/UDP) within a single region using a target pool (`www-pool`)—great when you need low-latency non-HTTP traffic or preserving client IPs. A Global External HTTP Application Load Balancer operates at Layer 7 behind a global Anycast IP (`lb-ipv4-1`) using a forwarding rule, target HTTP proxy, URL map (`web-map-http`), and backend service pointing to a Managed Instance Group (`lb-backend-group`). It gives you global routing, HTTP/HTTPS path-based routing, and centralized health checks—just remember to allow Google's health-check probe ranges (`130.211.0.0/22` and `35.191.0.0/16`) through your VPC firewall!"*

### Q4: "How would you secure SSH access to VMs in Google Cloud?"
> *"In `GSP322`, I hardened a VPC (`acme-vpc`) by deleting an overly broad `open-access` rule, keeping the bastion VM private with no public IP, and allowing TCP/22 strictly from Google IAP's range (`35.235.240.0/20`) via VM network tags. On the web server (`juice-shop`), I exposed only HTTP `:80` publicly and restricted internal SSH to the management subnet (`192.168.10.0/24`), then verified two-hop access using `gcloud compute ssh --tunnel-through-iap` and `--internal-ip`."*

### Q5: "Tell me about a serverless workflow you built on GCP."
> *"In `GSP315`, I built an event-driven thumbnail generator with a regional Cloud Storage bucket, a 2nd-gen Node.js 22 Cloud Run Function, Eventarc, and Pub/Sub. Uploading a photo triggers Sharp resizing to `64x64`, saves the thumbnail back to the bucket with filename checks to avoid infinite loops, and publishes the result to Pub/Sub."*
