# Google Cloud Plain-English Glossary

A beginner-friendly, easy-to-read dictionary of every Google Cloud term I have learned and practiced during the **Associate Cloud Engineer (ACE)** certification journey.

Each term has its own dedicated page with:
- **Simple Explanation** (plain English + real-world analogy)
- **Purpose** (why it exists)
- **What It Actually Does**
- **How I Used It in My Labs**

---

## Storage, Serverless & Messaging (`GSP315`)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **Cloud Storage & Buckets** | Online folders in the cloud for storing files like photos, videos, and backups | [cloud-storage-bucket.md](./cloud-storage-bucket.md) |
| **Pub/Sub Topic** | A digital bulletin board / mailbox that passes messages between cloud services | [pub-sub-topic.md](./pub-sub-topic.md) |
| **Cloud Run Function (2nd Gen)** | Small piece of code that runs automatically on demand without managing servers | [cloud-run-function.md](./cloud-run-function.md) |
| **Event Trigger & Eventarc** | The "alarm bell" that detects an event (like a file upload) and runs your code | [event-trigger-eventarc.md](./event-trigger-eventarc.md) |
| **Code Deployment, Runtime & Entry Point** | How your code is packaged, which engine runs it, and which function starts first | [code-deployment-runtime.md](./code-deployment-runtime.md) |

---

## Networking, Compute & Zero-Trust Security (`GSP322`)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **VPC Network, Subnets & CIDR** | Your private cloud neighborhood, its streets (subnets), and IP address ranges | [vpc-network-and-subnets.md](./vpc-network-and-subnets.md) |
| **VPC Firewall Rules (Ingress & Egress)** | The security gatekeeper allowing or blocking incoming/outgoing VM traffic by priority | [firewall-rules-ingress-egress.md](./firewall-rules-ingress-egress.md) |
| **VM Network Tags & Target Tags** | Labels ("wristbands") on VMs that tell firewall rules exactly which servers to protect | [network-tags.md](./network-tags.md) |
| **Bastion Host (Jump Box)** | A single locked-down checkpoint VM used to reach private internal servers safely | [bastion-host.md](./bastion-host.md) |
| **IAP TCP Forwarding** | Google's identity-checked encrypted tunnel (`35.235.240.0/20`) for SSH without public IPs | [iap-tcp-forwarding.md](./iap-tcp-forwarding.md) |
| **Compute Engine VMs & SSH** | Virtual computers in GCP (`e2-micro`), internal vs. external IPs, and automated SSH keys | [compute-engine-vm-and-ssh.md](./compute-engine-vm-and-ssh.md) |

---

## Core Platform, IAM & Operations (All Labs)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **IAM, Principals & Roles** | The security guard that decides *who* can do *what* in your cloud project | [iam-roles-and-principals.md](./iam-roles-and-principals.md) |
| **Service Accounts & Service Agents** | Special non-human accounts that let Google Cloud services talk to each other safely | [service-accounts.md](./service-accounts.md) |
| **Regions & Zones** | The physical locations (data centers) around the world where your cloud resources live | [regions-and-zones.md](./regions-and-zones.md) |
| **Cloud Shell & `gcloud` CLI** | A built-in browser terminal to control Google Cloud using fast text commands | [cloud-shell-and-gcloud.md](./cloud-shell-and-gcloud.md) |
