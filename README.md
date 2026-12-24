# Google Cloud Associate Cloud Engineer (ACE) — Hands-On Lab Portfolio

![Google Cloud](https://img.shields.io/badge/Google_Cloud-Associate_Cloud_Engineer-4285F4?style=for-the-badge&logo=google-cloud&logoColor=white)
![Skill Badges](https://img.shields.io/badge/Skill_Badges_Earned-2-34A853?style=for-the-badge)
![Glossary Terms](https://img.shields.io/badge/Plain--English_Glossary-15_Terms-FBBC05?style=for-the-badge)
![Program](https://img.shields.io/badge/Program-Get_Certified_Program-EA4335?style=for-the-badge)

A structured, hands-on portfolio documenting my journey toward the **Google Cloud Associate Cloud Engineer (ACE)** certification through Google's **Get Certified Program**.

This repository contains:
- **Hands-on Challenge Lab solutions** with architecture diagrams, Cloud Console & `gcloud` CLI workflows, deployed source code, automation scripts, and verification notes.
- **Plain-English Cloud Glossary** with **15 dedicated Markdown guides** explaining every GCP concept encountered across serverless, storage, networking, and security labs.
- **Living Progress Report** tracking completed courses, skill badges, Google Skills milestones, and real troubleshooting takeaways.
- **CV & Resume Highlights** summarizing practical cloud engineering skills demonstrated in live Google Cloud environments.

---

## Repository Structure

```text
.
├── README.md                                        # Portfolio overview & navigation
├── PROGRESS.md                                      # Certification journey & lab progress tracker
├── CV_HIGHLIGHTS.md                                 # Resume-ready bullet points & skill summary
├── glossary/                                        # 15 Plain-English GCP concept guides
│   ├── README.md                                    # Master categorized glossary index
│   ├── cloud-storage-bucket.md
│   ├── pub-sub-topic.md
│   ├── cloud-run-function.md
│   ├── event-trigger-eventarc.md
│   ├── code-deployment-runtime.md
│   ├── vpc-network-and-subnets.md
│   ├── firewall-rules-ingress-egress.md
│   ├── network-tags.md
│   ├── bastion-host.md
│   ├── iap-tcp-forwarding.md
│   ├── compute-engine-vm-and-ssh.md
│   ├── iam-roles-and-principals.md
│   ├── service-accounts.md
│   ├── regions-and-zones.md
│   └── cloud-shell-and-gcloud.md
└── labs/                                            # Completed hands-on labs, code & scripts
    ├── README.md                                    # Lab index & documentation template
    ├── gsp315-app-dev-environment-challenge/        # Lab 1: Event-Driven Thumbnail Pipeline
    │   ├── README.md                                # Full walkthrough (Console UI + CLI)
    │   ├── src/
    │   │   ├── index.js                             # Node.js 22 Cloud Run Function (Sharp + Pub/Sub)
    │   │   └── package.json
    │   └── screenshots/
    └── gsp322-build-secure-gcp-network-challenge/   # Lab 2: Zero-Trust VPC & IAP Bastion Network
        ├── README.md                                # Full Cloud Shell gcloud CLI walkthrough
        ├── scripts/
        │   └── setup-secure-network.sh              # Reusable VPC firewall hardening script
        └── screenshots/
```

---

## Featured Hands-On Projects

### 1. Zero-Trust VPC Network Hardening & IAP Bastion Architecture (`GSP322` — Intermediate Skill Badge Earned)
Hardened an insecure Google Cloud VPC (`acme-vpc`) completely via **`gcloud` CLI in Cloud Shell** for the **Build a Secure Google Cloud Network: Challenge Lab**:

```mermaid
flowchart LR
    Users["Public Internet<br/>(0.0.0.0/0)"] -- "ALLOW tcp:80" --> Juice["juice-shop VM<br/>192.168.11.2<br/>(HTTP + Internal SSH Tags)"]
    Admin["Engineer (Cloud Shell)"] -- "Authenticated<br/>IAP Tunnel" --> IAP["Google IAP<br/>35.235.240.0/20"]
    IAP -- "ALLOW tcp:22" --> Bastion["bastion VM (Private)<br/>192.168.10.2 | No Public IP<br/>(IAP SSH Tag)"]
    Bastion -- "ALLOW tcp:22<br/>from 192.168.10.0/24" --> Juice
```

- Audited and deleted the overly permissive `open-access` firewall rule (`ALLOW: tcp`) while preserving least-privilege egress rules.
- Started the private `bastion` host (`e2-micro`, `us-east4-c`, no external IP) and locked SSH access exclusively to Google's IAP proxy range (`35.235.240.0/20`).
- Implemented tag-based ingress rules exposing only HTTP (`tcp/80`) publicly on `juice-shop` and restricting internal SSH (`tcp/22`) strictly to `acme-mgmt-subnet` (`192.168.10.0/24`).
- Verified the end-to-end two-hop SSH flow: `--tunnel-through-iap` → `bastion` → `--internal-ip` → `juice-shop`.

👉 **[Read full GSP322 walkthrough & hardening script](./labs/gsp322-build-secure-gcp-network-challenge/README.md)**

---

### 2. Event-Driven Serverless Image Thumbnail Pipeline (`GSP315` — Skill Badge Earned)
Built in a live Google Cloud project for the **Set Up an App Dev Environment on Google Cloud: Challenge Lab**:

```mermaid
flowchart LR
    U["User Uploads Image<br/>(JPG / PNG)"] --> B["Cloud Storage Bucket<br/>(Regional: us-east4)"]
    B -- "Eventarc Trigger<br/>(object.v1.finalized)" --> F["Cloud Run Function (2nd Gen)<br/>memories-thumbnail-creator<br/>(Node.js 22 + Sharp)"]
    F -- "Saves 64x64 Thumbnail<br/>(*_64x64_thumbnail.*)" --> B
    F -- "Publishes Filename Message" --> P["Pub/Sub Topic<br/>topic-memories-653"]
    IAM["IAM Access Control<br/>(Least Privilege Cleanup)"] -. "Audits & Secures Project" .-> B
```

- Provisioned a Regional **Cloud Storage** bucket in `us-east4` and a **Pub/Sub** topic (`topic-memories-653`).
- Deployed a **2nd-gen Cloud Run Function** (`Node.js 22`) with an **Eventarc Cloud Storage trigger** and configured required service agent IAM roles.
- Verified automatic `64x64` thumbnail creation (`map.jpg` → `map_64x64_thumbnail.jpg`) with infinite-loop prevention and revoked stale IAM `Viewer` access.

👉 **[Read full GSP315 walkthrough & source code](./labs/gsp315-app-dev-environment-challenge/README.md)**

---

## Quick Navigation

| Resource | Description |
| :--- | :--- |
| **[Progress Report](./PROGRESS.md)** | Track completed labs, skill badges, weekly milestones, and how each task was completed |
| **[Plain-English GCP Glossary](./glossary/README.md)** | Easy-to-understand `.md` reference for all 15 Google Cloud concepts learned so far |
| **[Hands-On Labs](./labs/README.md)** | Detailed lab scenarios, step-by-step solutions (UI + CLI), code, scripts, and screenshots |
| **[CV Highlights](./CV_HIGHLIGHTS.md)** | Ready-to-use resume bullets and technical skills mapped to real lab work |

---

## Core Google Cloud Skills Practiced

- **Networking & Security:** Custom VPCs (`acme-vpc`), Subnets & CIDR ranges (`192.168.10.0/24`), Ingress/Egress Firewall Rules & Priority, VM Network Tags, Identity-Aware Proxy (IAP) TCP Forwarding (`35.235.240.0/20`), Private Bastion Host Architecture
- **Compute & Serverless:** Compute Engine VMs (`e2-micro`, internal vs. external IPs, SSH key propagation), Cloud Run Functions (2nd Gen, Node.js 22)
- **Storage & Messaging:** Cloud Storage (Regional buckets, Standard storage class), Cloud Pub/Sub topics, Eventarc triggers (`object.v1.finalized`)
- **IAM & Operations:** Principle of Least Privilege, principal role revocation, service agent IAM permissions, Google Cloud Console UI, Cloud Shell, `gcloud` CLI automation & verification
