# Certification Progress Report — Google Cloud Associate Cloud Engineer (ACE)

**Candidate:** Mufeez Ahmad  
**Track:** Google Cloud Associate Cloud Engineer (ACE) — *Get Certified Program*  
**Google Skills Progress:** 840+ Points | 2 Skill Badges Earned  
**Last Updated:** December 24, 2026  

---

## 1. Program & Skill Badge Tracker

| Stage | Course / Skill Badge | Difficulty | Status | Notes |
| :--- | :--- | :---: | :---: | :--- |
| Week 1 | Program Kickoff, Exam Guide Review Session 1 & Google Skills Activation | Foundational | Completed | Activated Google Skills credits and reviewed the ACE Exam Guide |
| Lab 1 | **Set Up an App Dev Environment on Google Cloud** (`GSP315` Challenge Lab) | Introductory | Completed (Badge Earned) | Built serverless Cloud Storage → Eventarc → Cloud Run Function → Pub/Sub pipeline & IAM cleanup |
| Lab 2 | **Build a Secure Google Cloud Network** (`GSP322` Challenge Lab) | Intermediate | Completed (Badge Earned) | Hardened `acme-vpc` firewalls, locked SSH behind IAP + private `bastion`, verified 2-hop SSH to `juice-shop` |
| Up Next | **Essential Google Cloud Infrastructure: Foundation** / Additional ACE Skill Badges | Intermediate | Next Up | Continue expanding hands-on networking, Load Balancing, Cloud Armor, GKE, and Monitoring |

---

## 2. Completed Hands-On Labs Log

### Lab 2: Build a Secure Google Cloud Network: Challenge Lab (`GSP322`)
- **Skill Badge Course:** Build a Secure Google Cloud Network *(Intermediate — Badge Earned)*
- **Zone / Network:** `us-east4-c` | Custom VPC `acme-vpc` (`acme-mgmt-subnet`: `192.168.10.0/24`)
- **Execution Method:** 100% **`gcloud` CLI in Cloud Shell**
- **Scenario:** Acted as a security consultant tightening network security for an e-commerce web app (`juice-shop`) by replacing overly permissive firewall rules with a zero-trust IAP + private bastion architecture.

#### Summary of What I Did & How I Did It

| Step | Objective | How I Solved It (`gcloud` CLI) | Verification |
| :--- | :--- | :--- | :--- |
| **1** | Audit VPC firewalls, subnets, and VMs | Ran `gcloud compute firewall-rules list`, `subnets list --filter="name=acme-mgmt-subnet"`, and `instances list` to discover `acme-vpc`, `192.168.10.0/24`, `bastion` (`TERMINATED`, no public IP), `juice-shop` (`192.168.11.2`), and the insecure `open-access` rule. | Confirmed exact CIDR, zone (`us-east4-c`), and overly permissive rule |
| **2** | Remove overly permissive firewall rule | Deleted `open-access` (`INGRESS`, `ALLOW: tcp`) using `gcloud compute firewall-rules delete open-access --quiet`, preserving baseline egress rules. | Confirmed `open-access` removed |
| **3** | Start the private `bastion` host | Started `bastion` via `gcloud compute instances start bastion --zone=us-east4-c` (confirmed internal IP `192.168.10.2`, no external IP). | `bastion` transitioned to `RUNNING` |
| **4** | Allow SSH (`tcp/22`) to `bastion` via IAP only | Created `grant-ssh-iap-ingress-ql-178` (`--source-ranges=35.235.240.0/20`, `--rules=tcp:22`, `--target-tags=grant-ssh-iap-ingress-ql-178`) and tagged `bastion`. | Verified rule & VM tag |
| **5** | Allow public HTTP (`tcp/80`) to `juice-shop` | Created `grant-http-ingress-ql-178` (`--source-ranges=0.0.0.0/0`, `--rules=tcp:80`, `--target-tags=grant-http-ingress-ql-178`) and tagged `juice-shop`. | Verified rule & VM tag |
| **6** | Allow internal SSH (`tcp/22`) from `acme-mgmt-subnet` to `juice-shop` | Created `grant-ssh-internal-ingress-ql-178` (`--source-ranges=192.168.10.0/24`, `--rules=tcp:22`, `--target-tags=grant-ssh-internal-ingress-ql-178`) and tagged `juice-shop`. | Verified rule & VM tag |
| **7** | Verify two-hop SSH via IAP → `bastion` → `juice-shop` | Ran `gcloud compute ssh bastion --zone=us-east4-c --tunnel-through-iap`, then from `bastion` ran `gcloud compute ssh juice-shop --zone=us-east4-c --internal-ip`. | Successfully landed on `bastion`, then `juice-shop` |

👉 **[Full GSP322 Walkthrough & Hardening Script](./labs/gsp322-build-secure-gcp-network-challenge/README.md)**

---

### Lab 1: Set Up an App Dev Environment on Google Cloud: Challenge Lab (`GSP315`)
- **Skill Badge Course:** Set Up an App Dev Environment on Google Cloud *(Introductory — Badge Earned)*
- **Region Used:** `us-east4` (Northern Virginia)
- **Execution Method:** Google Cloud Console UI (with `gcloud` CLI equivalents documented)
- **Scenario:** Acted as a junior cloud engineer at *Jooli Inc.* setting up the initial serverless photo-processing environment (*Memories*).

#### Summary of What I Did & How I Did It

| Task | Objective | How I Solved It | Status |
| :--- | :--- | :--- | :--- |
| **Task 1** | Create a Regional Cloud Storage bucket in `us-east4` | Created `<PROJECT_ID>-bucket` in **Region `us-east4`** with Standard storage class via **Cloud Storage → Buckets**. | Completed |
| **Task 2** | Create a Pub/Sub topic (`topic-memories-653`) | Created `topic-memories-653` via **Pub/Sub → Topics**. | Completed |
| **Task 3** | Build & test a 2nd-Gen Cloud Run Function (`memories-thumbnail-creator`) | Deployed Node.js 22 function in `us-east4` with Eventarc Cloud Storage trigger (`object.v1.finalized`), enabled APIs & service agent IAM roles, uploaded `map.jpg`, and verified `map_64x64_thumbnail.jpg` + Pub/Sub publish. | Completed |
| **Task 4** | Remove previous cloud engineer's IAM access | Audited **IAM & Admin → IAM** and removed the former engineer's `Viewer` role binding. | Completed (Skill Badge Earned) |

👉 **[Full GSP315 Walkthrough & Source Code](./labs/gsp315-app-dev-environment-challenge/README.md)**

---

## 3. Key Technical Takeaways

1. **Zero-Trust SSH with IAP (`35.235.240.0/20`) + Private Bastion:** Learned how to eliminate public SSH exposure completely by removing external IPs from bastion hosts and gating `tcp/22` behind Google IAP's proxy range and IAM authentication.
2. **Precision Matters in VPC Firewalls & Network Tags:** Experienced firsthand why target tags must match VM tags verbatim, why discovery (`subnets list`, `firewall-rules list`) always precedes rule creation, and how GCP firewall priority works (lower number = higher priority).
3. **End-to-End `gcloud` CLI Proficiency:** Progressed from Console UI in Lab 1 to executing an entire intermediate networking challenge lab (`GSP322`) directly through Cloud Shell `gcloud` commands.
4. **Event-Driven Serverless Architecture & Loop Prevention:** Mastered connecting Cloud Storage, Eventarc, 2nd-gen Cloud Run Functions, and Pub/Sub while preventing recursive bucket trigger loops.
5. **IAM Hygiene & Service Agent Propagation:** Practiced least-privilege user offboarding (`roles/viewer` removal) and service agent role configuration.

---

## 4. Next Planned Milestones

- [x] Add `GSP322` completion screenshots & Skill Badge proof to `labs/gsp322-build-secure-gcp-network-challenge/screenshots/`.
- [ ] Drop `GSP315` completion screenshots & badge proof into `labs/gsp315-app-dev-environment-challenge/screenshots/`.
- [ ] Complete remaining labs in **Build a Secure Google Cloud Network** (Application Load Balancer + Cloud Armor, Internal Load Balancing) if desired for deeper practice.
- [ ] Complete **Essential Google Cloud Infrastructure: Foundation** and document upcoming Compute, GKE, and Cloud Monitoring labs.
- [ ] Continue expanding `glossary/` with Load Balancing, Cloud Armor, Cloud NAT, Kubernetes (GKE), and Cloud Monitoring terms.
