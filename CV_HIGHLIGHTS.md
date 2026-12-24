# CV & LinkedIn Highlights — Google Cloud Associate Cloud Engineer

Use the sections below directly on your **CV / Resume**, **LinkedIn profile**, or during **technical interviews** to describe your hands-on Google Cloud work clearly and credibly.

---

## Resume Project Entries (Copy-Ready)

### 1. Multi-Tier Network (L4) & Global HTTP (L7) Load Balancing on GCP | Compute Engine
*Hands-On Cloud Infrastructure Lab (`GSP313`) — Associate Cloud Engineer Track* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Deployed and validated both a **Regional Passthrough Network Load Balancer (L4)** and a **Global External HTTP Application Load Balancer (L7)** on Google Cloud Compute Engine (`us-east4`) using **`gcloud` CLI** and **Cloud Console**.
- Automated provisioning of multi-VM Apache web fleets (`web1`–`web3`) and a **Managed Instance Group (`lb-backend-group`)** via immutable **Instance Templates**, Debian 12 images, and GCP Metadata Server startup scripts.
- Configured **Google Cloud health-check probe firewall rules** (`130.211.0.0/22`, `35.191.0.0/16` on `tcp/80`), regional & global **static external IPv4 addresses**, backend services, URL maps, target HTTP proxies, and forwarding rules, verifying live traffic distribution in the browser.

---

### 2. Zero-Trust VPC Network Hardening & IAP Bastion Architecture | Google Cloud Platform (GCP)
*Hands-On Cloud Security & Networking Lab (`GSP322` — Intermediate Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Audited and hardened a custom Google Cloud VPC (`acme-vpc`, `us-east4`) entirely via **`gcloud` CLI**, removing overly permissive TCP ingress rules (`open-access`) while maintaining default-deny egress controls.
- Implemented a **zero-trust bastion host architecture** with no public IP address, restricting administrative SSH (`tcp/22`) strictly to **Google Identity-Aware Proxy (IAP)** TCP forwarding (`35.235.240.0/20`) using targeted **VM network tags**.
- Segmented web and management traffic by exposing only public HTTP (`tcp/80`) to the application VM (`juice-shop`) and limiting internal SSH (`tcp/22`) exclusively to the management subnet CIDR (`192.168.10.0/24`), verifying end-to-end two-hop private access.

---

### 3. Event-Driven Serverless Media Processing Pipeline | Google Cloud Platform (GCP)
*Hands-On Cloud Engineering Lab (`GSP315` — Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Architected and deployed an **event-driven serverless image processing pipeline** on Google Cloud using **Cloud Storage**, **Cloud Run Functions (2nd Gen, Node.js 22)**, **Eventarc**, and **Cloud Pub/Sub** in the `us-east4` region.
- Configured automated **Cloud Storage object-finalized triggers** to process uploaded JPEG/PNG files with `sharp`, generating `64x64` thumbnails with built-in loop-prevention logic and publishing completion events to a **Pub/Sub** topic.
- Managed **IAM service agent permissions** and enforced least-privilege access by revoking stale project roles.

---

## Short Bullet Points (For a "Certifications / Training" Section)

- **Google Cloud Associate Cloud Engineer (In Progress — Get Certified Program):** Completed 3 hands-on GCP Challenge Labs (`GSP313` Load Balancing, `GSP315` App Dev Environment, and intermediate `GSP322` Secure Google Cloud Network) using **Cloud Shell (`gcloud` CLI)** and **Cloud Console**.
- Built and maintained a public GitHub portfolio (`github.com/mufeezahmad/gcp-associate-cloud-engineer`) with Mermaid architecture diagrams, reusable Bash/Node.js code, 23+ verified proof screenshots, and 19 plain-English GCP concept guides.

---

## Technical Skills / ATS Keywords Earned So Far

- **Cloud Platform & Automation:** Google Cloud Platform (GCP), Google Cloud Console, Cloud Shell, `gcloud` CLI, Bash Automation, Startup Scripts, GCP Metadata Server
- **Load Balancing & High Availability:** Regional Network Load Balancer (L4 Target Pools), Global External HTTP Application Load Balancer (L7), Managed Instance Groups (MIGs), Instance Templates, URL Maps, Target HTTP Proxies, Backend Services, Forwarding Rules, Health Checks (`130.211.0.0/22`, `35.191.0.0/16`), Regional & Global Static IPv4 Addresses
- **Networking & Security:** Custom VPC Networks, Subnets & CIDR (`192.168.10.0/24`), Ingress/Egress VPC Firewall Rules & Priority, VM Network Tags, Identity-Aware Proxy (IAP) TCP Forwarding (`35.235.240.0/20`), Private Bastion Host, Zero-Trust SSH, Google Cloud IAM (Least Privilege & Service Agents)
- **Compute, Storage & Serverless:** Compute Engine VMs (`e2-micro`, `e2-small`, `e2-medium`, Debian 12, Apache), Cloud Run Functions (2nd Gen, Node.js 22), Google Cloud Storage (Regional Buckets), Google Cloud Pub/Sub, Eventarc Triggers

---

## Interview Talking Points

### Q1: "When would you use a Network Load Balancer vs. an HTTP Application Load Balancer on GCP?"
> *"In my `GSP313` lab, I built both side-by-side. A Regional Passthrough Network Load Balancer operates at Layer 4 (TCP/UDP) within a single region using a target pool (`www-pool`)—great when you need low-latency non-HTTP traffic or preserving client IPs. A Global External HTTP Application Load Balancer operates at Layer 7 behind a global Anycast IP (`lb-ipv4-1`) using a forwarding rule, target HTTP proxy, URL map (`web-map-http`), and backend service pointing to a Managed Instance Group (`lb-backend-group`). It gives you global routing, HTTP/HTTPS path-based routing, and centralized health checks—just remember to allow Google's health-check probe ranges (`130.211.0.0/22` and `35.191.0.0/16`) through your VPC firewall!"*

### Q2: "How would you secure SSH access to VMs in Google Cloud?"
> *"In `GSP322`, I hardened a VPC (`acme-vpc`) by deleting an overly broad `open-access` rule, keeping the bastion VM private with no public IP, and allowing TCP/22 strictly from Google IAP's range (`35.235.240.0/20`) via VM network tags. On the web server (`juice-shop`), I exposed only HTTP `:80` publicly and restricted internal SSH to the management subnet (`192.168.10.0/24`), then verified two-hop access using `gcloud compute ssh --tunnel-through-iap` and `--internal-ip`."*

### Q3: "Tell me about a serverless workflow you built on GCP."
> *"In `GSP315`, I built an event-driven thumbnail generator with a regional Cloud Storage bucket, a 2nd-gen Node.js 22 Cloud Run Function, Eventarc, and Pub/Sub. Uploading a photo triggers Sharp resizing to `64x64`, saves the thumbnail back to the bucket with filename checks to avoid infinite loops, and publishes the result to Pub/Sub."*
