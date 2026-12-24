# Certification Progress Report — Google Cloud Associate Cloud Engineer (ACE)

**Candidate:** Mufeez Ahmad  
**Track:** Google Cloud Associate Cloud Engineer (ACE) — *Get Certified Program*  
**Google Skills Progress:** 891+ Points | 3 Challenge Labs Completed  
**Last Updated:** December 24, 2026  

---

## 1. Program & Skill Badge Tracker

| Stage | Course / Skill Badge | Difficulty | Status | Notes |
| :--- | :--- | :---: | :---: | :--- |
| Week 1 | **Implement Load Balancing on Compute Engine** (`GSP313` Challenge Lab — ★ Required) | Introductory | Completed (18 Screenshots) | Built Regional L4 Network LB (`www-pool`) + Global L7 HTTP Application LB (`web-map-http`) with MIG |
| Week 2 | **Set Up an App Dev Environment on Google Cloud** (`GSP315` Challenge Lab — ★ Required) | Introductory | Completed (Badge Earned) | Built serverless Cloud Storage → Eventarc → Cloud Run Function → Pub/Sub pipeline & IAM cleanup |
| Networking | **Build a Secure Google Cloud Network** (`GSP322` Challenge Lab) | Intermediate | Completed (Badge Earned + 5 Screenshots) | Hardened `acme-vpc` firewalls, locked SSH behind IAP + private `bastion`, verified 2-hop SSH to `juice-shop` |
| Up Next | **Google Cloud Fundamentals: Core Infrastructure** & **Essential Google Cloud Infrastructure: Foundation** | Foundational / Intermediate | Next Up | Continue ACE curriculum (GKE, Cloud Monitoring, Cloud SQL, Terraform/IaC) |

---

## 2. Completed Hands-On Labs Log

### Lab 3: Implement Load Balancing on Compute Engine: Challenge Lab (`GSP313`)
- **Skill Badge Course:** Implementing Cloud Load Balancing for Compute Engine *(Week 1 ★ Required)*
- **Region / Zone:** `us-east4` / `us-east4-c` | Network: `default` VPC
- **Execution Method:** Hybrid **Cloud Shell (`gcloud` CLI)** + **Google Cloud Console GUI verification**
- **Scenario:** Provisioned a fleet of Apache web servers and configured both a Regional Passthrough Network Load Balancer (L4) and a Global External HTTP Application Load Balancer (L7) backed by a Managed Instance Group.

#### Summary of What I Did & How I Did It

| Task | Objective | How I Solved It | Verification |
| :--- | :--- | :--- | :--- |
| **Task 1** | Create `web1`, `web2`, `web3` (`e2-small`, Debian 12, Apache) + `www-firewall-network-lb` | Resolved Bash `!` history expansion error (`set +H` + `--metadata-from-file=startup-script`), deleted partial VM from initial attempt, recreated `web1`–`web3` with tag `network-lb-tag` and Apache startup scripts, and opened `tcp:80` via `www-firewall-network-lb`. | All 3 VMs `RUNNING` in `us-east4-c` & serving Apache |
| **Task 2** | Configure Regional Passthrough Network Load Balancer | Reserved regional static external IP `network-lb-ip-1` (`136.107.56.128`), created `basic-check` HTTP health check, created target pool `www-pool` with `web1`–`web3`, and bound regional forwarding rule `www-rule` on port `80`. | `www-pool` active with all 3 backend VMs healthy (green) |
| **Task 3** | Create Global External HTTP Application Load Balancer | Built `lb-backend-template` (`e2-medium`, `debian-12`, tag `allow-health-check`, Metadata hostname startup script), created 2-VM Managed Instance Group `lb-backend-group`, opened `fw-allow-health-check` (`130.211.0.0/22`, `35.191.0.0/16` on `tcp:80`), reserved global IP `lb-ipv4-1` (`34.149.84.178`), and wired `http-basic-check` → `web-backend-service` → `web-map-http` → `http-lb-proxy` → `http-content-rule`. | Live browser test at `http://34.149.84.178` rendered `Page served from: lb-backend-group-8jcz` |

👉 **[Full GSP313 Walkthrough, Script & 18 Screenshots](./labs/gsp313-implement-load-balancing-challenge/README.md)**

---

### Lab 2: Build a Secure Google Cloud Network: Challenge Lab (`GSP322`)
- **Skill Badge Course:** Build a Secure Google Cloud Network *(Intermediate — Badge Earned)*
- **Zone / Network:** `us-east4-c` | Custom VPC `acme-vpc` (`acme-mgmt-subnet`: `192.168.10.0/24`)
- **Execution Method:** 100% **`gcloud` CLI in Cloud Shell**
- **Summary:** Audited `acme-vpc`, deleted overly permissive `open-access` firewall rule, started private `bastion` (no external IP), created tag-based ingress rules for IAP SSH (`35.235.240.0/20`), public HTTP (`0.0.0.0/0`), and internal management SSH (`192.168.10.0/24`), and verified two-hop SSH (`IAP → bastion → juice-shop`).

👉 **[Full GSP322 Walkthrough, Script & 5 Screenshots](./labs/gsp322-build-secure-gcp-network-challenge/README.md)**

---

### Lab 1: Set Up an App Dev Environment on Google Cloud: Challenge Lab (`GSP315`)
- **Skill Badge Course:** Set Up an App Dev Environment on Google Cloud *(Week 2 ★ Required — Badge Earned)*
- **Region Used:** `us-east4` (Northern Virginia)
- **Execution Method:** Google Cloud Console UI (with `gcloud` CLI equivalents documented)
- **Summary:** Created Regional Cloud Storage bucket, Pub/Sub topic (`topic-memories-653`), and 2nd-gen Node.js 22 Cloud Run Function (`memories-thumbnail-creator`) with Eventarc trigger + Sharp thumbnail generation + infinite-loop guard, then removed a former engineer's IAM `Viewer` role.

👉 **[Full GSP315 Walkthrough & Source Code](./labs/gsp315-app-dev-environment-challenge/README.md)**

---

## 3. Key Technical Takeaways

1. **L4 Passthrough vs. L7 Global HTTP Load Balancing:** Practiced the architectural difference between Regional Target Pool Network LBs (`www-pool`) and Global HTTP Application LBs (`web-map-http` + URL maps + target proxies + MIGs).
2. **Google Cloud Health Check Probe Ranges (`130.211.0.0/22`, `35.191.0.0/16`):** Learned why `fw-allow-health-check` with matching VM network tags (`allow-health-check`) is essential so GCP probes can verify backend health.
3. **Clean Startup Script Deployment in Cloud Shell:** Learned to disable Bash `!` history expansion (`set +H`) and pass scripts via `--metadata-from-file=startup-script=...` rather than inline double-quoted strings.
4. **Zero-Trust SSH with IAP (`35.235.240.0/20`) + Private Bastion:** Eliminated public SSH exposure while maintaining verified two-hop admin access.
5. **Event-Driven Serverless Architecture & IAM Hygiene:** Built loop-safe Storage → Eventarc → Cloud Run Function → Pub/Sub pipelines and enforced least-privilege IAM offboarding.

---

## 4. Next Planned Milestones

- [x] Add `GSP322` completion screenshots & Skill Badge proof (`5 screenshots`).
- [x] Add `GSP313` completion screenshots & live browser proof (`18 screenshots`).
- [ ] Drop `GSP315` completion screenshots & badge proof into `labs/gsp315-app-dev-environment-challenge/screenshots/`.
- [ ] Complete next ACE track courses (**Essential Google Cloud Infrastructure: Foundation**, GKE, Cloud Monitoring) and add new lab folders & glossary terms.
