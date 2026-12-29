# GSP321 — Develop Your Google Cloud Network: Challenge Lab

![Lab ID](https://img.shields.io/badge/Lab_ID-GSP321-4285F4?style=flat-square&logo=google-cloud)
![Region](https://img.shields.io/badge/Region-us--central1-34A853?style=flat-square)
![Zone](https://img.shields.io/badge/Zone-us--central1--f-34A853?style=flat-square)
![Services](https://img.shields.io/badge/Services-Multi--VPC_%7C_Multi--NIC_Bastion_%7C_Cloud_SQL_%7C_GKE_%7C_Monitoring_%7C_IAM-FBBC05?style=flat-square)
![Badge](https://img.shields.io/badge/Skill_Badge-Intermediate_Earned-EA4335?style=flat-square)

---

## Scenario Overview

As a cloud engineer supporting the **Griffin** team at Jooli Inc., I built an end-to-end multi-VPC WordPress development stack spanning custom VPC networking, a dual-NIC bastion host, Cloud SQL (MySQL 8.0), Google Kubernetes Engine (GKE), Cloud Monitoring, and IAM delegation:

1. **Task 1 — Development VPC (`griffin-dev-vpc`):** Created a custom-mode VPC with two subnets in `us-central1`: `griffin-dev-wp` (`192.168.16.0/20`) and `griffin-dev-mgmt` (`192.168.32.0/20`).
2. **Task 2 — Production VPC (`griffin-prod-vpc`):** Created a second isolated custom-mode VPC with `griffin-prod-wp` (`192.168.48.0/20`) and `griffin-prod-mgmt` (`192.168.64.0/20`).
3. **Task 3 — Dual-NIC Bastion Host (`griffin-bastion`):** Deployed an `e2-medium` bastion VM with two network interfaces bridging `griffin-dev-mgmt` and `griffin-prod-mgmt`, with SSH ingress configured.
4. **Task 4 — Cloud SQL MySQL Instance (`griffin-dev-db`):** Provisioned a MySQL 8.0 Cloud SQL instance in `us-central1`, connected via Cloud SQL Auth Proxy, and initialized the `wordpress` database and `wp_user` privileges.
5. **Task 5 — GKE Cluster (`griffin-dev`):** Created a 2-node (`e2-standard-4`) GKE cluster inside `griffin-dev-vpc` / `griffin-dev-wp` in `us-central1-f`.
6. **Task 6 — Prepare Kubernetes Secrets & Storage:** Copied WordPress manifests from `gs://spls/gsp321/wp-k8s`, applied `wp-env.yaml` (secrets + PersistentVolumeClaim), generated `key.json` for `cloud-sql-proxy`, and created the `cloudsql-instance-credentials` Kubernetes secret.
7. **Task 7 — Deploy WordPress & LoadBalancer:** Injected `griffin-dev-db`'s connection name into `wp-deployment.yaml`, deployed the WordPress + Cloud SQL Proxy sidecar pods, exposed `wp-service.yaml` (`LoadBalancer` on `:80`), and confirmed the live WordPress installer at `http://34.121.149.111/wp-admin/install.php?step=1`.
8. **Task 8 — Enable Cloud Monitoring:** Created and verified an HTTP Uptime Check (`griffin-wordpress-uptime`) returning `200 (OK)` against the WordPress LoadBalancer endpoint.
9. **Task 9 — IAM Access Delegation:** Granted `Monitoring Editor` (`roles/monitoring.editor`) to the second engineer (`student-01-35a270ca74fe@qwiklabs.net`) using `--condition=None`.

---

## Multi-VPC, Cloud SQL & GKE Architecture

```mermaid
flowchart TB
    Internet["Public Internet<br/>(HTTP :80)"] --> LB["GKE LoadBalancer Service<br/>34.121.149.111:80"]
    Monitor["Cloud Monitoring Uptime Check<br/>griffin-wordpress-uptime (200 OK)"] -. "HTTP GET / (1 min)" .-> LB

    subgraph DevVPC["Custom VPC: griffin-dev-vpc (us-central1)"]
        subgraph DevWP["Subnet: griffin-dev-wp (192.168.16.0/20)"]
            GKE["GKE Cluster: griffin-dev (2x e2-standard-4)<br/>WordPress Pod + Cloud SQL Proxy Sidecar<br/>PVC + K8s Secrets (wp_user, key.json)"]
        end
        subgraph DevMgmt["Subnet: griffin-dev-mgmt (192.168.32.0/20)"]
            NIC0["NIC 0"]
        end
    end

    subgraph ProdVPC["Custom VPC: griffin-prod-vpc (us-central1)"]
        subgraph ProdMgmt["Subnet: griffin-prod-mgmt (192.168.64.0/20)"]
            NIC1["NIC 1"]
        end
        ProdWP["Subnet: griffin-prod-wp (192.168.48.0/20)"]
    end

    LB --> GKE
    GKE -- "Cloud SQL Auth Proxy<br/>(cloud-sql-proxy SA)" --> SQL["Cloud SQL (MySQL 8.0)<br/>griffin-dev-db<br/>Database: wordpress | User: wp_user"]
    Bastion["Multi-NIC Bastion Host<br/>griffin-bastion (e2-medium)"] --- NIC0
    Bastion --- NIC1
```

---

## Step-by-Step Solution (`gcloud` CLI, `kubectl` & Cloud Console)

A complete, parameterized automation script is saved at [`scripts/setup-griffin-network.sh`](./scripts/setup-griffin-network.sh).

### Tasks 1 & 2: Create Custom Development & Production VPCs

```bash
export PROJECT_ID=$(gcloud config get-value project)
export REGION="us-central1"
export ZONE="us-central1-f"

# Development VPC & subnets
gcloud compute networks create griffin-dev-vpc --subnet-mode=custom
gcloud compute networks subnets create griffin-dev-wp \
  --network=griffin-dev-vpc --region="$REGION" --range=192.168.16.0/20
gcloud compute networks subnets create griffin-dev-mgmt \
  --network=griffin-dev-vpc --region="$REGION" --range=192.168.32.0/20

# Production VPC & subnets
gcloud compute networks create griffin-prod-vpc --subnet-mode=custom
gcloud compute networks subnets create griffin-prod-wp \
  --network=griffin-prod-vpc --region="$REGION" --range=192.168.48.0/20
gcloud compute networks subnets create griffin-prod-mgmt \
  --network=griffin-prod-vpc --region="$REGION" --range=192.168.64.0/20

# Allow SSH via IAP on both VPCs
gcloud compute firewall-rules create griffin-dev-allow-ssh \
  --network=griffin-dev-vpc --allow=tcp:22 --source-ranges=35.235.240.0/20
gcloud compute firewall-rules create griffin-prod-allow-ssh \
  --network=griffin-prod-vpc --allow=tcp:22 --source-ranges=35.235.240.0/20
```

---

### Task 3: Create Multi-NIC Bastion Host

```bash
gcloud compute instances create griffin-bastion \
  --zone="$ZONE" \
  --machine-type=e2-medium \
  --network-interface=subnet=griffin-dev-mgmt,no-address \
  --network-interface=subnet=griffin-prod-mgmt
```

---

### Task 4: Create Cloud SQL MySQL Instance & Initialize WordPress Database

```bash
gcloud sql instances create griffin-dev-db \
  --database-version=MYSQL_8_0 \
  --tier=db-n1-standard-1 \
  --region="$REGION" \
  --root-password="stormwind_rules"

export DB_CONN_NAME=$(gcloud sql instances describe griffin-dev-db --format="value(connectionName)")

# Non-interactive Cloud SQL Auth Proxy connection (avoids interactive handshake timeout)
cloud-sql-proxy "$DB_CONN_NAME" --port 3307 &
PROXY_PID=$!
sleep 3

MYSQL_PWD="stormwind_rules" mysql -h 127.0.0.1 -P 3307 -u root <<'EOF'
CREATE DATABASE IF NOT EXISTS wordpress;
CREATE USER IF NOT EXISTS "wp_user"@"%" IDENTIFIED BY "stormwind_rules";
GRANT ALL PRIVILEGES ON wordpress.* TO "wp_user"@"%";
FLUSH PRIVILEGES;
EOF

kill "$PROXY_PID" 2>/dev/null || true
```

---

### Task 5: Create GKE Cluster (`griffin-dev`)

```bash
gcloud container clusters create griffin-dev \
  --zone="$ZONE" \
  --network=griffin-dev-vpc \
  --subnetwork=griffin-dev-wp \
  --machine-type=e2-standard-4 \
  --num-nodes=2
```

---

### Tasks 6 & 7: Configure Kubernetes Secrets, Volume & Deploy WordPress

```bash
gcloud container clusters get-credentials griffin-dev --zone="$ZONE" --project="$PROJECT_ID"

mkdir -p ~/wp-k8s && cd ~/wp-k8s
gsutil -m cp -r gs://spls/gsp321/wp-k8s/* .

# Configure WordPress DB credentials and PersistentVolumeClaim
sed -i 's/username_goes_here/wp_user/g; s/password_goes_here/stormwind_rules/g; s/change_me/stormwind_rules/g' wp-env.yaml
kubectl apply -f wp-env.yaml

# Create Cloud SQL Proxy service account key secret for sidecar container
gcloud iam service-accounts keys create key.json \
  --iam-account="cloud-sql-proxy@${PROJECT_ID}.iam.gserviceaccount.com"
kubectl create secret generic cloudsql-instance-credentials --from-file=key.json

# Inject Cloud SQL connection name, deploy WordPress, and expose LoadBalancer
sed -i "s|YOUR_SQL_INSTANCE|${DB_CONN_NAME}|g" wp-deployment.yaml
kubectl apply -f wp-deployment.yaml
kubectl apply -f wp-service.yaml

kubectl get svc -A
```

*Browser Verification:* `wordpress` LoadBalancer received external IP `34.121.149.111`, and opening `http://34.121.149.111/wp-admin/install.php?step=1` loaded the live WordPress installer.

---

### Tasks 8 & 9: Cloud Monitoring Uptime Check & IAM Delegation

- **Task 8 (Cloud Monitoring Console):** Created HTTP Uptime Check `griffin-wordpress-uptime` targeting `http://34.121.149.111/` (1-minute frequency) and tested it live (`Responded with "200 (OK)" in 1,765 ms`).
- **Task 9 (IAM Delegation):** Granted `Monitoring Editor` (`roles/monitoring.editor`) to the second engineer:

```bash
export SECOND_USER="student-01-35a270ca74fe@qwiklabs.net"

gcloud projects add-iam-policy-binding "$PROJECT_ID" \
  --member="user:${SECOND_USER}" \
  --role="roles/monitoring.editor" \
  --condition=None
```

---

## Troubleshooting Notes & Lessons Learned

- **Cloud SQL Interactive Handshake Drop (`ERROR 2013 (HY000)`):** Interactive `gcloud sql connect` dropped the initial packet while waiting at the password prompt. Switching to a direct background `cloud-sql-proxy` tunnel + non-interactive `MYSQL_PWD=... mysql -h 127.0.0.1` executed all four SQL statements cleanly in one shot.
- **Avoid Re-Running `instances create` After Conflict:** Once `griffin-dev-db` already exists, verify state (`RUNNABLE`) via `gcloud sql instances describe` and `gcloud sql operations list` rather than re-running `create`.
- **Production Security Note (Cloud SQL Auth Proxy Keys):** While this lab uses a downloaded `key.json` Kubernetes Secret for the Cloud SQL Proxy sidecar, production GKE clusters should use **Workload Identity Federation for GKE** to eliminate static JSON keys.
- **Conditional IAM Policies (`--condition=None`):** Like `GSP342`, this project included an `allow_only_curriculum_roles` IAM condition, requiring `--condition=None` when binding `roles/monitoring.editor` via `gcloud`.

---

## Key Proof Screenshots (Full Walkthrough in [`./screenshots/`](./screenshots/README.md))

### Task 1 — `griffin-dev-vpc` Custom Subnets (`192.168.16.0/20` & `192.168.32.0/20`)
![griffin-dev-vpc Subnets](./screenshots/01-task1-griffin-dev-vpc-subnets.png)

### Task 7 — WordPress `LoadBalancer` Active (`34.121.149.111`) & Live Installer
![WordPress LoadBalancer Service in Cloud Shell](./screenshots/04-task7-kubectl-wordpress-loadbalancer-ip.png)
![Live WordPress Installer in Browser](./screenshots/05-task7-wordpress-installer-live-browser.png)

### Task 8 — Cloud Monitoring Uptime Check (`200 OK`)
![Uptime Check griffin-wordpress-uptime Test 200 OK](./screenshots/09-task8-uptime-check-test-200-ok.png)

### Task 9 — `Monitoring Editor` Granted to Second Engineer
![IAM Monitoring Editor Verified](./screenshots/13-task9-iam-monitoring-editor-verified.png)

👉 **[Browse all step-by-step screenshots](./screenshots/README.md)**
