# GSP322 — Build a Secure Google Cloud Network: Challenge Lab

![Lab ID](https://img.shields.io/badge/Lab_ID-GSP322-4285F4?style=flat-square&logo=google-cloud)
![Level](https://img.shields.io/badge/Level-Intermediate-orange?style=flat-square)
![Zone](https://img.shields.io/badge/Zone-us--east4--c-34A853?style=flat-square)
![Services](https://img.shields.io/badge/Services-VPC_%7C_Firewall_Rules_%7C_IAP_%7C_Compute_Engine_%7C_Bastion-EA4335?style=flat-square)

---

## Scenario Overview

Brought in as a **Google Cloud security consultant** for a small business running a high-traffic web application (**`juice-shop`**) inside a custom VPC (**`acme-vpc`**). The initial deployment had an overly permissive firewall rule (`open-access` allowing all TCP ports) and an unconfigured administrative access path.

### Security Requirements Enforced
1. **Remove overly permissive firewall rules** (`open-access` allowing unrestricted TCP ingress).
2. **Keep the `bastion` host private** (no external/public IP address) and bring it online (`RUNNING`).
3. **Restrict SSH (`tcp/22`) to `bastion` exclusively via Google Identity-Aware Proxy (IAP)** (`35.235.240.0/20`) using a VM network tag.
4. **Expose only HTTP (`tcp/80`) publicly** to `juice-shop` (`0.0.0.0/0`) using a VM network tag.
5. **Restrict internal SSH (`tcp/22`) to `juice-shop`** so it is reachable *only* from the management subnet (`acme-mgmt-subnet`, `192.168.10.0/24`) via the `bastion` host.
6. **Verify the two-hop zero-trust SSH path:** Cloud Shell → IAP Tunnel → `bastion` → internal IP → `juice-shop`.

---

## Hardened Network Architecture

```mermaid
flowchart LR
    subgraph Internet["Public Internet"]
        Users["Website Visitors<br/>(0.0.0.0/0)"]
        Admin["Cloud Engineer / Admin<br/>(Cloud Shell)"]
    end

    IAP["Google Cloud IAP<br/>TCP Forwarding<br/>35.235.240.0/20"]

    subgraph VPC["Custom VPC: acme-vpc (us-east4)"]
        subgraph Mgmt["acme-mgmt-subnet (192.168.10.0/24)"]
            Bastion["VM: bastion (e2-micro)<br/>Internal IP: 192.168.10.2<br/>External IP: NONE<br/>Tag: grant-ssh-iap-ingress-ql-178"]
        end

        subgraph App["App Subnet (192.168.11.0/24)"]
            Juice["VM: juice-shop (e2-micro)<br/>Internal IP: 192.168.11.2<br/>External IP: Public<br/>Tags: grant-http-ingress-ql-178,<br/>grant-ssh-internal-ingress-ql-178"]
        end
    end

    Users -- "ALLOW tcp:80<br/>(grant-http-ingress-ql-178)" --> Juice
    Admin -- "Authenticated HTTPS<br/>IAP Tunnel" --> IAP
    IAP -- "ALLOW tcp:22<br/>(grant-ssh-iap-ingress-ql-178)" --> Bastion
    Bastion -- "ALLOW tcp:22 from 192.168.10.0/24<br/>(grant-ssh-internal-ingress-ql-178)" --> Juice
```

---

## Step-by-Step Solution (`gcloud` CLI via Cloud Shell)

A reusable script containing the full workflow is available at [`scripts/setup-secure-network.sh`](./scripts/setup-secure-network.sh).

### Step 1: Audit Existing Network, Subnets, Firewall Rules & VMs
Before making any changes, I inspected the live environment to discover exact VPC names, CIDR blocks, zones, and overly broad rules:

```bash
gcloud compute firewall-rules list --filter="network:acme-vpc"
gcloud compute networks subnets list --filter="name=acme-mgmt-subnet"
gcloud compute instances list
```

**Discovered Environment:**
- **VPC Network:** `acme-vpc`
- **Management Subnet:** `acme-mgmt-subnet` → **`192.168.10.0/24`** (`us-east4`)
- **VMs (both `e2-micro` in `us-east4-c`):**
  - `bastion` — Internal IP `192.168.10.2`, **no external IP**, status `TERMINATED`
  - `juice-shop` — Internal IP `192.168.11.2`, public external IP, status `RUNNING`
- **Security Vulnerability Found:** `open-access` (`INGRESS`, priority `1000`, `ALLOW: tcp`) on `acme-vpc`, exposing all TCP ports.
- **Baseline Egress Rules Preserved:** `acme-vpc-allow-http-https-dns-egress` (`900`), `acme-vpc-allow-internal-ssh-egress` (`900`), and `acme-vpc-deny-all-egress` (`1000`).

---

### Step 2: Delete the Overly Permissive Firewall Rule
Removed `open-access` while preserving the existing least-privilege egress rules:

```bash
gcloud compute firewall-rules delete open-access --quiet
```

---

### Step 3: Start the Private Bastion Host
Started the stopped `bastion` VM (confirming it retains no public IP address):

```bash
gcloud compute instances start bastion --zone=us-east4-c
```
*Output confirmed internal IP: `192.168.10.2`.*

---

### Step 4: Create Least-Privilege Ingress Firewall Rules & Attach Network Tags

#### 4a. Allow SSH (`tcp/22`) to `bastion` Only via IAP (`35.235.240.0/20`)
```bash
gcloud compute firewall-rules create grant-ssh-iap-ingress-ql-178 \
  --network=acme-vpc \
  --direction=INGRESS \
  --action=ALLOW \
  --rules=tcp:22 \
  --source-ranges=35.235.240.0/20 \
  --target-tags=grant-ssh-iap-ingress-ql-178

gcloud compute instances add-tags bastion \
  --zone=us-east4-c \
  --tags=grant-ssh-iap-ingress-ql-178
```

#### 4b. Allow Public HTTP (`tcp/80`) to `juice-shop`
```bash
gcloud compute firewall-rules create grant-http-ingress-ql-178 \
  --network=acme-vpc \
  --direction=INGRESS \
  --action=ALLOW \
  --rules=tcp:80 \
  --source-ranges=0.0.0.0/0 \
  --target-tags=grant-http-ingress-ql-178

gcloud compute instances add-tags juice-shop \
  --zone=us-east4-c \
  --tags=grant-http-ingress-ql-178
```

#### 4c. Allow Internal SSH (`tcp/22`) from `acme-mgmt-subnet` (`192.168.10.0/24`) to `juice-shop`
```bash
gcloud compute firewall-rules create grant-ssh-internal-ingress-ql-178 \
  --network=acme-vpc \
  --direction=INGRESS \
  --action=ALLOW \
  --rules=tcp:22 \
  --source-ranges=192.168.10.0/24 \
  --target-tags=grant-ssh-internal-ingress-ql-178

gcloud compute instances add-tags juice-shop \
  --zone=us-east4-c \
  --tags=grant-ssh-internal-ingress-ql-178
```

---

### Step 5: Verify Secure Two-Hop SSH (Cloud Shell → IAP → `bastion` → `juice-shop`)

1. **Connect to private `bastion` via IAP TCP forwarding:**
   ```bash
   gcloud compute ssh bastion --zone=us-east4-c --tunnel-through-iap
   ```
   *Result:* Generated SSH keys, propagated instance SSH metadata, tunneled through IAP, and landed on `bastion` (`Linux bastion 6.1.0-59-cloud-amd64`).

2. **Hop from `bastion` to `juice-shop` over the private internal network:**
   ```bash
   gcloud compute ssh juice-shop --zone=us-east4-c --internal-ip
   ```
   *Result:* Propagated project SSH metadata and connected privately to `juice-shop` (`Linux juice-shop 6.1.0-59-cloud-amd64`).

---

### Step 6: Final Configuration Audit

Verified the final firewall rule table and VM network tags:

```bash
gcloud compute firewall-rules list --filter="network:acme-vpc"
gcloud compute instances describe bastion --zone=us-east4-c --format="value(tags.items)"
gcloud compute instances describe juice-shop --zone=us-east4-c --format="value(tags.items)"
```

**Final Active Firewall Rules on `acme-vpc`:**

| Rule Name | Direction | Priority | Allow / Deny | Purpose |
| :--- | :--- | :---: | :--- | :--- |
| `acme-vpc-allow-http-https-dns-egress` | EGRESS | 900 | ALLOW `udp:53,123`, `tcp:53,80,443` | Baseline outbound DNS/NTP/web |
| `acme-vpc-allow-internal-ssh-egress` | EGRESS | 900 | ALLOW `tcp:22` | Allows `bastion` outbound internal SSH |
| `acme-vpc-deny-all-egress` | EGRESS | 1000 | DENY `all` | Default-deny catch-all for egress |
| `grant-ssh-iap-ingress-ql-178` | INGRESS | 1000 | ALLOW `tcp:22` (`35.235.240.0/20`) | IAP-only SSH into `bastion` |
| `grant-http-ingress-ql-178` | INGRESS | 1000 | ALLOW `tcp:80` (`0.0.0.0/0`) | Public web traffic to `juice-shop` |
| `grant-ssh-internal-ingress-ql-178` | INGRESS | 1000 | ALLOW `tcp:22` (`192.168.10.0/24`) | Internal SSH from management subnet to `juice-shop` |

---

## Troubleshooting Notes & Lessons Learned

- **Exact Tag Matching Matters:** Initially I created the three firewall rules with generic names/tags (`ssh-iap`, `http-server`, `ssh-internal`), which worked functionally for SSH hopping, but the automated lab verifier required the exact session-specific tag names (`grant-ssh-iap-ingress-ql-178`, `grant-http-ingress-ql-178`, `grant-ssh-internal-ingress-ql-178`). I deleted the generic rules, re-created all three with the exact required target tags, and verified them via `gcloud compute instances describe`.
- **Why IAP (`35.235.240.0/20`) Beats Opening Port 22 to `0.0.0.0/0`:** By giving `bastion` **no public IP** and restricting ingress TCP/22 strictly to Google's IAP proxy range (`35.235.240.0/20`), SSH is never exposed to internet scanners—Google authenticates the engineer's IAM identity *before* forwarding a single TCP packet.
- **Egress Deny-All Pattern:** Notice how `acme-vpc` pairs priority-900 allow-egress rules with a priority-1000 `deny-all-egress` rule (remember: **lower priority number wins** in GCP firewall evaluation!).

---

## Screenshots & Proof of Work

### 1. Course Overview — Build a Secure Google Cloud Network
![Course Overview - Build a Secure Google Cloud Network](./screenshots/01-course-overview-build-secure-gcp-network.png)

### 2. Cloud Shell VPC & Firewall Audit (`acme-vpc`)
![Cloud Shell VPC and Firewall Audit](./screenshots/02-cloud-shell-vpc-firewall-audit.png)

### 3. Deleting `open-access`, Starting `bastion` & Creating IAP Firewall Rule
![Deleting open-access, starting bastion, and creating IAP SSH firewall rule](./screenshots/03-gcloud-firewall-hardening-and-bastion-start.png)

### 4. Challenge Lab Verified in Course Curriculum
![Build a Secure Google Cloud Network Challenge Lab Verified](./screenshots/04-challenge-lab-verified-curriculum.png)

### 5. Skill Badge Earned — Completed
![Build a Secure Google Cloud Network Skill Badge Completed](./screenshots/05-skill-badge-completed.png)
