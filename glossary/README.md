# Google Cloud Plain-English Glossary

A beginner-friendly, easy-to-read dictionary of every Google Cloud term I have learned and practiced during the **Associate Cloud Engineer (ACE)** certification journey (**27 terms** and growing!).

Each term has its own dedicated page with:
- **Simple Explanation** (plain English + real-world analogy)
- **Purpose** (why it exists)
- **What It Actually Does**
- **How I Used It in My Labs**

---

## Multi-VPC Networking, Cloud SQL, GKE & Monitoring (`GSP321`)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **Multi-VPC & Multi-NIC VMs** | Isolating Dev vs. Prod VPCs and bridging management subnets with a dual-NIC bastion host | [multi-nic-vm-and-multi-vpc.md](./multi-nic-vm-and-multi-vpc.md) |
| **Cloud SQL & Cloud SQL Auth Proxy** | Managed MySQL/PostgreSQL databases and encrypted IAM-authenticated sidecar proxy connections | [cloud-sql-and-auth-proxy.md](./cloud-sql-and-auth-proxy.md) |
| **Kubernetes Secrets & PVCs** | Storing sensitive credentials securely and persisting container files across Pod restarts | [kubernetes-secrets-and-pvc.md](./kubernetes-secrets-and-pvc.md) |
| **Cloud Monitoring Uptime Checks** | Global automated `200 OK` availability probes and `roles/monitoring.editor` delegation | [cloud-monitoring-uptime-checks.md](./cloud-monitoring-uptime-checks.md) |

---

## Cloud Security, Custom IAM & Private GKE (`GSP342`)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **IAM Custom Roles & Conditions** | Custom-cut least-privilege permissions (`projects/<ID>/roles/...`) and conditional IAM policies | [iam-custom-roles-and-conditions.md](./iam-custom-roles-and-conditions.md) |
| **GKE Private Cluster** | Isolated Kubernetes nodes and private-only control plane (`--enable-private-nodes`, `--enable-private-endpoint`) | [gke-private-cluster.md](./gke-private-cluster.md) |
| **Master Authorized Networks** | Strict CIDR allowlist (e.g., `/32` jumphost IP) controlling who can reach the GKE API server | [master-authorized-networks.md](./master-authorized-networks.md) |
| **`kubectl` & `gke-gcloud-auth-plugin`** | Kubernetes CLI, `--internal-ip` kubeconfig setup, and GCP token auth plugin | [kubectl-and-gke-auth-plugin.md](./kubectl-and-gke-auth-plugin.md) |

---

## Load Balancing & Managed Compute (`GSP313`)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **Network LB (L4) vs. Application LB (L7)** | Regional TCP/UDP passthrough vs. Global HTTP/HTTPS smart traffic distribution | [network-vs-application-load-balancer.md](./network-vs-application-load-balancer.md) |
| **Instance Templates, Startup Scripts & MIGs** | Reusable VM blueprints, boot scripts, and auto-managed server groups | [instance-template-and-mig.md](./instance-template-and-mig.md) |
| **Health Checks & Probe IP Ranges** | Automated server pulse checks from Google's `130.211.0.0/22` & `35.191.0.0/16` probes | [health-checks-and-probes.md](./health-checks-and-probes.md) |
| **Static IPs, Forwarding Rules, Proxies & URL Maps** | The 5-step relay chain that routes public web traffic to backend VMs | [url-map-proxy-forwarding-rule.md](./url-map-proxy-forwarding-rule.md) |

---

## Networking, Compute & Zero-Trust Security (`GSP322`)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **VPC Network, Subnets & CIDR** | Your private cloud neighborhood, its streets (subnets), and IP address ranges | [vpc-network-and-subnets.md](./vpc-network-and-subnets.md) |
| **VPC Firewall Rules (Ingress & Egress)** | The security gatekeeper allowing or blocking incoming/outgoing VM traffic by priority | [firewall-rules-ingress-egress.md](./firewall-rules-ingress-egress.md) |
| **VM Network Tags & Target Tags** | Labels ("wristbands") on VMs that tell firewall rules exactly which servers to protect | [network-tags.md](./network-tags.md) |
| **Bastion Host (Jump Box)** | A single locked-down checkpoint VM used to reach private internal servers safely | [bastion-host.md](./bastion-host.md) |
| **IAP TCP Forwarding** | Google's identity-checked encrypted tunnel (`35.235.240.0/20`) for SSH without public IPs | [iap-tcp-forwarding.md](./iap-tcp-forwarding.md) |
| **Compute Engine VMs & SSH** | Virtual computers in GCP (`e2-micro`/`e2-small`), internal vs. external IPs, and SSH keys | [compute-engine-vm-and-ssh.md](./compute-engine-vm-and-ssh.md) |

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

## Core Platform, IAM & Operations (All Labs)

| Term | Short Summary | Guide |
| :--- | :--- | :--- |
| **IAM, Principals & Roles** | The security guard that decides *who* can do *what* in your cloud project | [iam-roles-and-principals.md](./iam-roles-and-principals.md) |
| **Service Accounts & Service Agents** | Special non-human accounts that let Google Cloud services talk to each other safely | [service-accounts.md](./service-accounts.md) |
| **Regions & Zones** | The physical locations (data centers) around the world where your cloud resources live | [regions-and-zones.md](./regions-and-zones.md) |
| **Cloud Shell & `gcloud` CLI** | A built-in browser terminal to control Google Cloud using fast text commands | [cloud-shell-and-gcloud.md](./cloud-shell-and-gcloud.md) |
