# Certification Progress Report — Google Cloud Associate Cloud Engineer (ACE)

**Candidate:** Mufeez Ahmad  
**Track:** Google Cloud Associate Cloud Engineer (ACE) — *Get Certified Program*  
**Google Skills Progress:** 1054+ Points | 5 Challenge Labs Completed (4 Skill Badges Earned)  
**Last Updated:** December 29, 2026  

---

## 1. Program & Skill Badge Tracker

| Stage | Course / Skill Badge | Difficulty | Status | Notes |
| :--- | :--- | :---: | :---: | :--- |
| Week 1 | **Implement Load Balancing on Compute Engine** (`GSP313` Challenge Lab — ★ Required) | Introductory | Completed (18 Screenshots) | Built Regional L4 Network LB (`www-pool`) + Global L7 HTTP Application LB (`web-map-http`) with MIG |
| Week 2 | **Set Up an App Dev Environment on Google Cloud** (`GSP315` Challenge Lab — ★ Required) | Introductory | Completed (Badge Earned) | Built serverless Cloud Storage → Eventarc → Cloud Run Function → Pub/Sub pipeline & IAM cleanup |
| Networking | **Build a Secure Google Cloud Network** (`GSP322` Challenge Lab) | Intermediate | Completed (Badge Earned + 5 Screenshots) | Hardened `acme-vpc` firewalls, locked SSH behind IAP + private `bastion`, verified 2-hop SSH to `juice-shop` |
| Cloud Security | **Implement Cloud Security Fundamentals on Google Cloud** (`GSP342` Challenge Lab) | Intermediate | Completed (Badge Earned + 13 Screenshots) | Bound custom IAM role + observability roles to node SA, deployed private GKE cluster `orca-cluster-352` with `/32` master authorized network, deployed `hello-server` via `orca-jumphost` |
| Full-Stack GCP | **Develop Your Google Cloud Network** (`GSP321` Challenge Lab) | Intermediate | Completed (Badge Earned) | Built Dev & Prod VPCs, dual-NIC `griffin-bastion`, Cloud SQL MySQL `griffin-dev-db`, 2-node GKE WordPress + Auth Proxy, `200 OK` Uptime Check, and `roles/monitoring.editor` IAM delegation |
| Up Next | **Google Cloud Fundamentals: Core Infrastructure** & **Essential Google Cloud Infrastructure: Foundation** | Foundational / Intermediate | Next Up | Continue ACE curriculum (Terraform/IaC, BigQuery, Cloud Spanner, Pub/Sub) |

---

## 2. Completed Hands-On Labs Log

### Lab 5: Develop Your Google Cloud Network: Challenge Lab (`GSP321`)
- **Skill Badge Course:** Develop Your Google Cloud Network *(Intermediate — Badge Earned)*
- **Region / Zone:** `us-central1` / `us-central1-f` | Networks: Custom VPCs `griffin-dev-vpc` & `griffin-prod-vpc`
- **Execution Method:** **`gcloud` CLI & `kubectl` in Cloud Shell** + **Cloud Monitoring & IAM Console Verification**
- **Scenario:** Built a complete multi-VPC WordPress development stack for the Griffin team with isolated dev/prod networks, a dual-NIC bastion VM, Cloud SQL MySQL 8.0, a 2-node GKE cluster with Cloud SQL Auth Proxy sidecar, an HTTP Uptime Check, and IAM delegation.

#### Summary of What I Did & How I Did It

| Task | Objective | How I Solved It | Verification |
| :--- | :--- | :--- | :--- |
| **Tasks 1–2** | Create `griffin-dev-vpc` & `griffin-prod-vpc` with custom subnets | Created both custom-mode VPCs with non-overlapping `/20` subnets (`192.168.16.0/20`, `192.168.32.0/20`, `192.168.48.0/20`, `192.168.64.0/20`) and IAP SSH firewall rules (`35.235.240.0/20`). | Subnets verified in VPC Network Console |
| **Task 3** | Deploy dual-NIC bastion host (`griffin-bastion`) | Provisioned `e2-medium` VM in `us-central1-f` with two `--network-interface` attachments bridging `griffin-dev-mgmt` and `griffin-prod-mgmt`. | Multi-NIC bastion running and reachable via SSH |
| **Task 4** | Create Cloud SQL MySQL (`griffin-dev-db`) & WordPress DB | Created MySQL 8.0 instance in `us-central1`; bypassed interactive `gcloud sql connect` drop (`ERROR 2013`) using background `cloud-sql-proxy` + non-interactive `mysql` to create `wordpress` DB and `wp_user` privileges. | `griffin-dev-db` `RUNNABLE` with `wordpress` DB initialized |
| **Tasks 5–7** | Deploy 2-node GKE (`griffin-dev`) & WordPress stack | Created 2-node `e2-standard-4` GKE cluster in `griffin-dev-wp`, configured `wp-env.yaml` (Secrets + PVC) and `cloudsql-instance-credentials` (`key.json`), injected `DB_CONN_NAME` into `wp-deployment.yaml`, and exposed `wp-service.yaml`. | LoadBalancer IP `34.121.149.111` rendered live WordPress installer |
| **Tasks 8–9** | Enable Uptime Check & delegate Monitoring Editor IAM | Created HTTP Uptime Check `griffin-wordpress-uptime` targeting `http://34.121.149.111/` and bound `roles/monitoring.editor` (`--condition=None`) to `student-01-35a270ca74fe@qwiklabs.net`. | Uptime check passed (`200 OK` in `1,765 ms`) & IAM role verified |

👉 **[Full GSP321 Walkthrough, Script & Screenshots](./labs/gsp321-develop-google-cloud-network-challenge/README.md)**

---

### Lab 4: Implement Cloud Security Fundamentals on Google Cloud: Challenge Lab (`GSP342`)
- **Skill Badge Course:** Implement Cloud Security Fundamentals on Google Cloud *(Intermediate — Badge Earned)*
- **Region / Zone:** `us-central1` / `us-central1-f` | Network: Custom VPC `orca-build-vpc` (`orca-build-subnet` & `orca-mgmt-subnet`)
- **Execution Method:** **`gcloud` CLI in Cloud Shell** + **`kubectl` via SSH on `orca-jumphost`** + **Cloud Console Verification**
- **Scenario:** Secured a new GKE Standard private cluster for the Orca development team with a dedicated least-privilege service account, custom Cloud Storage IAM role, private-only control plane endpoint, `/32` Master Authorized Network, and internal workload deployment via jumphost.

#### Summary of What I Did & How I Did It

| Task | Objective | How I Solved It | Verification |
| :--- | :--- | :--- | :--- |
| **Task 1** | Review pre-created custom IAM role (`orca_storage_editor_157`) | Inspected the custom role via `gcloud iam roles describe` and IAM Console, verifying its 5 Cloud Storage bucket/object permissions and full resource path `projects/<PROJECT_ID>/roles/orca_storage_editor_157`. | Confirmed all 5 required `storage.*` permissions (`GA` stage) |
| **Task 2** | Verify dedicated cluster service account | Verified `orca-private-cluster-262-sa@<PROJECT_ID>.iam.gserviceaccount.com` via `gcloud iam service-accounts describe` and IAM Service Accounts Console. | Service account confirmed `Enabled` |
| **Task 3** | Bind 3 built-in roles + custom role to cluster SA | Ran `gcloud projects add-iam-policy-binding ... --condition=None` in a loop for `roles/monitoring.viewer`, `roles/monitoring.metricWriter`, `roles/logging.logWriter`, and `projects/<PROJECT_ID>/roles/orca_storage_editor_157`. | All 4 roles visible under IAM for `orca-private-cluster-262-sa` |
| **Task 4** | Deploy zonal GKE Standard private cluster (`orca-cluster-352`) | Provisioned 1-node (`pd-standard`, 50 GB) private cluster in `orca-build-vpc`/`orca-build-subnet` with `--enable-ip-alias`, `--enable-private-nodes`, `--enable-private-endpoint`, `--master-ipv4-cidr=172.16.0.0/28`, and `--master-authorized-networks=192.168.10.2/32` (after cleanly deleting an initial `orca-cluster-262` naming mismatch from Cloud Shell). | `orca-cluster-352` `Running` with private endpoint `172.16.0.2` |
| **Task 5** | Deploy `hello-server` from `orca-jumphost` | SSH'd into `orca-jumphost` (using pre-configured `orca-sa-jumphost`), verified `kubectl` + `google-cloud-cli-gke-gcloud-auth-plugin`, ran `get-credentials --internal-ip`, deployed `hello-server`, and exposed `LoadBalancer` on `:8080`. | `hello-server` Deployment `OK` (`1/1` Pods) + Intermediate Skill Badge earned |

👉 **[Full GSP342 Walkthrough, Script & 13 Screenshots](./labs/gsp342-cloud-security-fundamentals-challenge/README.md)**

---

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

1. **Multi-VPC Isolation, Multi-NIC Bastions & Cloud SQL Auth Proxy:** Practiced separating dev/prod VPCs, bridging management subnets via a dual-NIC VM, connecting reliably to Cloud SQL MySQL via background `cloud-sql-proxy` (solving `ERROR 2013` interactive handshake drops), and wiring Kubernetes Secrets, PVCs, and Uptime Checks.
2. **Private GKE Cluster Hardening & Least-Privilege IAM:** Practiced combining private nodes, private-only control plane endpoints (`172.16.0.0/28`), `/32` Master Authorized Networks, dedicated node service accounts (`orca-private-cluster-262-sa`), custom IAM roles (`projects/<ID>/roles/...`), and `--condition=None` policy bindings.
2. **Separation of Duties Between Cluster Admin & Developer Identities:** Experienced firsthand why `orca-sa-jumphost` (`roles/container.developer`) can deploy workloads via `kubectl --internal-ip` while cluster lifecycle commands (`create`/`delete`) remain restricted to `roles/container.clusterAdmin`.
3. **L4 Passthrough vs. L7 Global HTTP Load Balancing:** Practiced the architectural difference between Regional Target Pool Network LBs (`www-pool`) and Global HTTP Application LBs (`web-map-http` + URL maps + target proxies + MIGs).
4. **Google Cloud Health Check Probe Ranges (`130.211.0.0/22`, `35.191.0.0/16`):** Learned why `fw-allow-health-check` with matching VM network tags (`allow-health-check`) is essential so GCP probes can verify backend health.
5. **Clean Startup Script Deployment in Cloud Shell:** Learned to disable Bash `!` history expansion (`set +H`) and pass scripts via `--metadata-from-file=startup-script=...` rather than inline double-quoted strings.
6. **Zero-Trust SSH with IAP (`35.235.240.0/20`) + Private Bastion:** Eliminated public SSH exposure while maintaining verified two-hop admin access.
7. **Event-Driven Serverless Architecture & IAM Hygiene:** Built loop-safe Storage → Eventarc → Cloud Run Function → Pub/Sub pipelines and enforced least-privilege IAM offboarding.

---

## 4. Next Planned Milestones

- [x] Add `GSP322` completion screenshots & Skill Badge proof (`5 screenshots`).
- [x] Add `GSP313` completion screenshots & live browser proof (`18 screenshots`).
- [x] Add `GSP342` Private GKE & Cloud Security completion screenshots & Intermediate Skill Badge proof (`13 screenshots`).
- [x] Add `GSP321` Multi-VPC, Cloud SQL, GKE WordPress & Monitoring walkthrough & Intermediate Skill Badge proof.
- [ ] Drop `GSP315` completion screenshots & badge proof into `labs/gsp315-app-dev-environment-challenge/screenshots/`.
- [ ] Complete next ACE track courses (**Essential Google Cloud Infrastructure: Foundation**, Terraform/IaC, BigQuery) and add new lab folders & glossary terms.
