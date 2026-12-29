# Google Cloud Associate Cloud Engineer (ACE) — Hands-On Lab Portfolio

![Google Cloud](https://img.shields.io/badge/Google_Cloud-Associate_Cloud_Engineer-4285F4?style=for-the-badge&logo=google-cloud&logoColor=white)
![Challenge Labs](https://img.shields.io/badge/Challenge_Labs_Completed-4-34A853?style=for-the-badge)
![Glossary Terms](https://img.shields.io/badge/Plain--English_Glossary-23_Terms-FBBC05?style=for-the-badge)
![Program](https://img.shields.io/badge/Program-Get_Certified_Program-EA4335?style=for-the-badge)

A structured, hands-on portfolio documenting my journey toward the **Google Cloud Associate Cloud Engineer (ACE)** certification through Google's **Get Certified Program**.

This repository contains:
- **4 Completed Challenge Lab solutions** with Mermaid architecture diagrams, Cloud Console & `gcloud` CLI workflows, deployed source code, Bash automation scripts, and **36 verified proof screenshots**.
- **Plain-English Cloud Glossary** with **23 dedicated Markdown guides** explaining every GCP concept encountered across Private GKE, IAM Security, Load Balancing, VPC Networking, Compute, Storage, and Serverless labs.
- **Living Progress Report** tracking completed courses, skill badges, Google Skills points, and real troubleshooting takeaways.
- **CV & Resume Highlights** summarizing practical cloud engineering skills demonstrated in live Google Cloud environments.

---

## Repository Structure

```text
.
├── README.md                                        # Portfolio overview & navigation
├── PROGRESS.md                                      # Certification journey & lab progress tracker
├── CV_HIGHLIGHTS.md                                 # Resume-ready bullet points & skill summary
├── glossary/                                        # 23 Plain-English GCP concept guides
│   ├── README.md                                    # Master categorized glossary index
│   ├── iam-custom-roles-and-conditions.md
│   ├── gke-private-cluster.md
│   ├── master-authorized-networks.md
│   ├── kubectl-and-gke-auth-plugin.md
│   ├── network-vs-application-load-balancer.md
│   ├── instance-template-and-mig.md
│   ├── health-checks-and-probes.md
│   ├── url-map-proxy-forwarding-rule.md
│   ├── vpc-network-and-subnets.md
│   ├── firewall-rules-ingress-egress.md
│   ├── network-tags.md
│   ├── bastion-host.md
│   ├── iap-tcp-forwarding.md
│   ├── compute-engine-vm-and-ssh.md
│   ├── cloud-storage-bucket.md
│   ├── pub-sub-topic.md
│   ├── cloud-run-function.md
│   ├── event-trigger-eventarc.md
│   ├── code-deployment-runtime.md
│   ├── iam-roles-and-principals.md
│   ├── service-accounts.md
│   ├── regions-and-zones.md
│   └── cloud-shell-and-gcloud.md
└── labs/                                            # Completed hands-on labs, code & scripts
    ├── README.md                                    # Lab index & documentation template
    ├── gsp315-app-dev-environment-challenge/        # Lab 1: Event-Driven Thumbnail Pipeline
    ├── gsp322-build-secure-gcp-network-challenge/   # Lab 2: Zero-Trust VPC & IAP Bastion Network (5 screenshots)
    ├── gsp313-implement-load-balancing-challenge/   # Lab 3: Network (L4) & Global HTTP (L7) Load Balancers (18 screenshots)
    └── gsp342-cloud-security-fundamentals-challenge/# Lab 4: Custom IAM & Private GKE Cluster Security (13 screenshots)
```

---

## Featured Hands-On Projects

### 1. Least-Privilege IAM & Private GKE Cluster Security (`GSP342` — Intermediate Skill Badge Earned)
Deployed and hardened a **Private GKE Standard Cluster** (`orca-cluster-352`) in a custom VPC (`orca-build-vpc`) via **`gcloud` CLI & `kubectl`** for **Implement Cloud Security Fundamentals on Google Cloud: Challenge Lab**:

```mermaid
flowchart LR
    Jump["orca-jumphost (192.168.10.2/32)<br/>SA: orca-sa-jumphost"] -- "kubectl (--internal-ip)<br/>Master Authorized Network" --> CP["Private GKE Control Plane<br/>172.16.0.2 (172.16.0.0/28)<br/>Public Endpoint Disabled"]
    CP --> Cluster["orca-cluster-352 (us-central1-f)<br/>Private Node + hello-server (1/1 OK)"]
    Cluster -- "Node SA: orca-private-cluster-262-sa" --> IAM["Least-Privilege IAM<br/>3 Logging/Monitoring Roles +<br/>Custom Role: orca_storage_editor_157"]
```

- Verified pre-created custom role (`orca_storage_editor_157`) and dedicated node service account (`orca-private-cluster-262-sa`), binding 3 built-in observability roles + the custom Cloud Storage role with `--condition=None`.
- Provisioned private GKE cluster `orca-cluster-352` (`--enable-private-nodes`, `--enable-private-endpoint`, `--enable-ip-alias`, `--master-authorized-networks=192.168.10.2/32`), connected from `orca-jumphost` via `--internal-ip` and `gke-gcloud-auth-plugin`, and deployed `hello-server` (`LoadBalancer :8080`).

👉 **[Read full GSP342 walkthrough, Bash script & 13 screenshots](./labs/gsp342-cloud-security-fundamentals-challenge/README.md)**

---

### 2. Network (L4) & Global HTTP (L7) Load Balancing on Compute Engine (`GSP313`)
Built both a **Regional Passthrough Network Load Balancer** and a **Global External HTTP Application Load Balancer** with Managed Instance Groups for **Implement Load Balancing on Compute Engine: Challenge Lab**:

```mermaid
flowchart LR
    Internet["Public Internet (:80)"]
    Internet --> L4["Regional Network LB (L4)<br/>network-lb-ip-1 → www-pool<br/>(web1, web2, web3 | e2-small)"]
    Internet --> L7["Global HTTP ALB (L7)<br/>lb-ipv4-1 → http-lb-proxy → web-map-http<br/>→ web-backend-service → lb-backend-group (MIG, e2-medium)"]
    Probes["Google Health Probes<br/>130.211.0.0/22 & 35.191.0.0/16"] -- "fw-allow-health-check" --> L7
```

- Provisioned `web1`, `web2`, `web3` (`e2-small`, Debian 12, Apache startup scripts) and `www-firewall-network-lb`.
- Configured Regional Passthrough Network LB (`network-lb-ip-1`, `basic-check`, `www-pool`, `www-rule`) across all 3 healthy VMs.
- Built Global HTTP Application LB (`lb-backend-template`, Managed Instance Group `lb-backend-group`, `fw-allow-health-check`, `lb-ipv4-1`, `http-basic-check`, `web-backend-service`, `web-map-http`, `http-lb-proxy`) and confirmed live browser routing (`Page served from: lb-backend-group-8jcz`).

👉 **[Read full GSP313 walkthrough, Bash script & 18 screenshots](./labs/gsp313-implement-load-balancing-challenge/README.md)**

---

### 3. Zero-Trust VPC Network Hardening & IAP Bastion Architecture (`GSP322` — Intermediate Skill Badge Earned)
Hardened an insecure Google Cloud VPC (`acme-vpc`) completely via **`gcloud` CLI in Cloud Shell** for **Build a Secure Google Cloud Network: Challenge Lab**:

```mermaid
flowchart LR
    Users["Public Internet<br/>(0.0.0.0/0)"] -- "ALLOW tcp:80" --> Juice["juice-shop VM<br/>192.168.11.2"]
    Admin["Engineer (Cloud Shell)"] -- "Authenticated<br/>IAP Tunnel" --> IAP["Google IAP<br/>35.235.240.0/20"]
    IAP -- "ALLOW tcp:22" --> Bastion["bastion VM (Private)<br/>192.168.10.2 | No Public IP"]
    Bastion -- "ALLOW tcp:22<br/>from 192.168.10.0/24" --> Juice
```

- Deleted the overly permissive `open-access` firewall rule while preserving default-deny egress controls.
- Locked SSH behind private `bastion` + IAP TCP forwarding (`35.235.240.0/20`), exposed only HTTP `:80` on `juice-shop`, and verified two-hop private SSH.

👉 **[Read full GSP322 walkthrough, script & 5 screenshots](./labs/gsp322-build-secure-gcp-network-challenge/README.md)**

---

### 4. Event-Driven Serverless Image Thumbnail Pipeline (`GSP315` — Skill Badge Earned)
Built a serverless photo-processing pipeline for **Set Up an App Dev Environment on Google Cloud: Challenge Lab**:

```mermaid
flowchart LR
    U["Image Upload"] --> B["Cloud Storage Bucket<br/>(Regional: us-east4)"]
    B -- "Eventarc Trigger<br/>(object.v1.finalized)" --> F["Cloud Run Function (2nd Gen)<br/>memories-thumbnail-creator<br/>(Node.js 22 + Sharp)"]
    F -- "Saves 64x64 Thumbnail" --> B
    F -- "Publishes Filename" --> P["Pub/Sub Topic<br/>topic-memories-653"]
```

- Deployed Regional Cloud Storage (`us-east4`), Pub/Sub (`topic-memories-653`), and a 2nd-gen Node.js 22 Cloud Run Function with Eventarc trigger, loop prevention, and IAM role cleanup.

👉 **[Read full GSP315 walkthrough & source code](./labs/gsp315-app-dev-environment-challenge/README.md)**

---

## Quick Navigation

| Resource | Description |
| :--- | :--- |
| **[Progress Report](./PROGRESS.md)** | Track completed labs, skill badges, weekly milestones, and how each task was completed |
| **[Plain-English GCP Glossary](./glossary/README.md)** | Easy-to-understand `.md` reference for all 23 Google Cloud concepts learned so far |
| **[Hands-On Labs](./labs/README.md)** | Detailed lab scenarios, step-by-step solutions (UI + CLI), code, scripts, and screenshots |
| **[CV Highlights](./CV_HIGHLIGHTS.md)** | Ready-to-use resume bullets and technical skills mapped to real lab work |

---

## Core Google Cloud Skills Practiced

- **Cloud Security, IAM & Private GKE:** Custom IAM Roles (`projects/<ID>/roles/...`), IAM Policy Conditions (`--condition=None`), Dedicated Least-Privilege Node Service Accounts, Private GKE Standard Clusters (`--enable-private-nodes`, `--enable-private-endpoint`, `--enable-ip-alias`), Master Authorized Networks (`/32`), `kubectl` & `gke-gcloud-auth-plugin` (`--internal-ip`), Kubernetes Deployments & LoadBalancer Services
- **Load Balancing & Scaling:** Regional Passthrough Network Load Balancer (L4 Target Pools), Global External HTTP Application Load Balancer (L7 Backend Services, URL Maps, Target HTTP Proxies, Forwarding Rules), Static External IPs (Regional & Global), Instance Templates, Managed Instance Groups (MIGs), Health Checks & Probe Firewalls (`130.211.0.0/22`, `35.191.0.0/16`)
- **Networking & Security:** Custom VPCs (`acme-vpc`), Subnets & CIDR (`192.168.10.0/24`), Ingress/Egress VPC Firewall Rules & Priority, VM Network Tags, Identity-Aware Proxy (IAP) TCP Forwarding (`35.235.240.0/20`), Private Bastion Host Architecture
- **Compute & Serverless:** Compute Engine VMs (`e2-micro`, `e2-small`, `e2-medium`, Debian 12, startup scripts, GCP Metadata Server), Cloud Run Functions (2nd Gen, Node.js 22)
- **Storage, Messaging & IAM:** Cloud Storage (Regional buckets), Cloud Pub/Sub, Eventarc triggers, IAM Least Privilege & Service Agents, Google Cloud Console UI, Cloud Shell, `gcloud` CLI & Bash Automation
