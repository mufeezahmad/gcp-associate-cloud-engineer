# CV & LinkedIn Highlights — Google Cloud Associate Cloud Engineer

Use the sections below directly on your **CV / Resume**, **LinkedIn profile**, or during **technical interviews** to describe your hands-on Google Cloud work clearly and credibly.

---

## Resume Project Entries (Copy-Ready)

### 1. Zero-Trust VPC Network Hardening & IAP Bastion Architecture | Google Cloud Platform (GCP)
*Hands-On Cloud Security & Networking Lab (`GSP322` — Intermediate Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Audited and hardened a custom Google Cloud VPC (`acme-vpc`, `us-east4`) entirely via **`gcloud` CLI**, removing overly permissive TCP ingress rules (`open-access`) while maintaining default-deny egress controls.
- Implemented a **zero-trust bastion host architecture** with no public IP address, restricting administrative SSH (`tcp/22`) strictly to **Google Identity-Aware Proxy (IAP)** TCP forwarding (`35.235.240.0/20`) using targeted **VM network tags**.
- Segmented web and management traffic by exposing only public HTTP (`tcp/80`) to the application VM (`juice-shop`) and limiting internal SSH (`tcp/22`) exclusively to the management subnet CIDR (`192.168.10.0/24`).
- Validated end-to-end two-hop private access (`Cloud Shell → IAP Tunnel → bastion → internal IP → juice-shop`) and packaged the workflow into a reusable Bash automation script.

---

### 2. Event-Driven Serverless Media Processing Pipeline | Google Cloud Platform (GCP)
*Hands-On Cloud Engineering Lab (`GSP315` — Skill Badge Earned)* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Architected and deployed an **event-driven serverless image processing pipeline** on Google Cloud using **Cloud Storage**, **Cloud Run Functions (2nd Gen, Node.js 22)**, **Eventarc**, and **Cloud Pub/Sub** in the `us-east4` region.
- Configured automated **Cloud Storage object-finalized triggers** to process uploaded JPEG/PNG files with `sharp`, generating `64x64` thumbnails with built-in loop-prevention logic and publishing completion events to a **Pub/Sub** topic.
- Managed **IAM security and service agent permissions** (Eventarc Service Agent, Eventarc Event Receiver, Service Account Token Creator, Pub/Sub Publisher) and enforced least-privilege access by revoking stale project roles.

---

## Short Bullet Points (For a "Certifications / Training" Section)

- **Google Cloud Associate Cloud Engineer (In Progress — Get Certified Program):** Completing hands-on cloud infrastructure, networking, and serverless labs using **Google Cloud Console** and **`gcloud` CLI**; earned both the *Set Up an App Dev Environment on Google Cloud* (`GSP315`) and intermediate *Build a Secure Google Cloud Network* (`GSP322`) Skill Badges.
- Documented every lab, architecture diagram, automation script, and 15+ plain-English GCP concepts in a public GitHub portfolio (`github.com/mufeezahmad/gcp-associate-cloud-engineer`).

---

## Technical Skills / ATS Keywords Earned So Far

- **Cloud Platform & CLI:** Google Cloud Platform (GCP), Google Cloud Console, Cloud Shell, `gcloud` CLI, Bash Automation
- **Networking & Security:** Custom VPC Networks, Subnets & CIDR (`192.168.10.0/24`), Ingress/Egress VPC Firewall Rules, VM Network Tags, Identity-Aware Proxy (IAP) TCP Forwarding (`35.235.240.0/20`), Bastion Host (Jump Box), Zero-Trust SSH, Google Cloud IAM (Least Privilege & Service Agents)
- **Compute & Serverless:** Compute Engine VMs (`e2-micro`), Cloud Run Functions (2nd Gen), Node.js 22, Event-Driven Architecture
- **Storage & Messaging:** Google Cloud Storage (Regional Buckets), Google Cloud Pub/Sub, Eventarc Triggers

---

## Interview Talking Points

### Q1: "How would you secure SSH access to VMs in Google Cloud?"
> *"In my GCP networking challenge lab (`GSP322`), I hardened a VPC (`acme-vpc`) that originally had an overly broad `open-access` rule allowing all TCP traffic. I removed that rule, kept the bastion host completely private with no external IP, and created a tag-based ingress rule allowing TCP/22 strictly from Google IAP's proxy range (`35.235.240.0/20`). For the web server (`juice-shop`), I opened only port 80 publicly and restricted internal SSH solely to the management subnet's CIDR (`192.168.10.0/24`). Then I verified the full two-hop flow: tunneling through IAP into the bastion with `gcloud compute ssh --tunnel-through-iap`, and hopping privately to the web server via `--internal-ip`."*

### Q2: "Tell me about a serverless workflow you built on GCP."
> *"I built an event-driven photo thumbnail pipeline (`GSP315`) using a regional Cloud Storage bucket in `us-east4`, a 2nd-generation Node.js 22 Cloud Run Function, Eventarc, and Pub/Sub. Uploading a photo triggers the function to download it, resize it to 64×64 using Sharp, save it back to the bucket while checking filenames to prevent recursive trigger loops, and publish the thumbnail name to Pub/Sub. Afterward, I audited IAM and removed a former engineer's Viewer role."*
