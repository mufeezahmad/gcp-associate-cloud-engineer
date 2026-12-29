# GSP342 — Implement Cloud Security Fundamentals on Google Cloud: Challenge Lab

![Lab ID](https://img.shields.io/badge/Lab_ID-GSP342-4285F4?style=flat-square&logo=google-cloud)
![Region](https://img.shields.io/badge/Region-us--central1-34A853?style=flat-square)
![Zone](https://img.shields.io/badge/Zone-us--central1--f-34A853?style=flat-square)
![Services](https://img.shields.io/badge/Services-IAM_Custom_Roles_%7C_Service_Accounts_%7C_Private_GKE_%7C_kubectl-FBBC05?style=flat-square)
![Badge](https://img.shields.io/badge/Skill_Badge-Intermediate_Earned-EA4335?style=flat-square)

---

## Scenario Overview

As a junior member of the **Orca** security team at Jooli Inc., I deployed, hardened, and validated a **Private Google Kubernetes Engine (GKE) Standard cluster** in the custom `orca-build-vpc` network using least-privilege IAM and private-only control plane access:

1. **Task 1 — Review Custom Security Role:** Inspected the pre-created project-level custom IAM role `orca_storage_editor_157` (`projects/<PROJECT_ID>/roles/orca_storage_editor_157`) and confirmed its 5 Cloud Storage permissions (`storage.buckets.get`, `storage.objects.get`, `storage.objects.list`, `storage.objects.update`, `storage.objects.create`).
2. **Task 2 — Verify Cluster Service Account:** Verified the dedicated node service account `orca-private-cluster-262-sa@<PROJECT_ID>.iam.gserviceaccount.com` in IAM & Admin.
3. **Task 3 — Bind Least-Privilege IAM Roles:** Bound the three GKE minimum observability roles (`roles/monitoring.viewer`, `roles/monitoring.metricWriter`, `roles/logging.logWriter`) plus the custom role `projects/<PROJECT_ID>/roles/orca_storage_editor_157` to `orca-private-cluster-262-sa` using `--condition=None`.
4. **Task 4 — Deploy Private GKE Standard Cluster:** Created zonal GKE Standard private cluster `orca-cluster-352` in `us-central1-f` on `orca-build-vpc` / `orca-build-subnet` (`1` node, `pd-standard` 50 GB, IP alias, private nodes, private endpoint disabled from public internet, `/28` control plane CIDR `172.16.0.0/28`), authorizing only `orca-jumphost` (`192.168.10.2/32`) via Master Authorized Networks.
5. **Task 5 — Deploy Application via Private Jumphost:** Connected over SSH to `orca-jumphost` (authenticated via its dedicated `orca-sa-jumphost` service account), configured `google-cloud-cli-gke-gcloud-auth-plugin`, fetched internal cluster credentials (`--internal-ip`), deployed `hello-server` (`gcr.io/google-samples/hello-app:1.0`), and exposed it on port `8080` via a `LoadBalancer` Service.

---

## Private GKE & Least-Privilege IAM Architecture

```mermaid
flowchart LR
    Admin["Security Engineer<br/>(Cloud Shell / SSH)"] -- "SSH" --> Jump["orca-jumphost<br/>192.168.10.2/32<br/>Subnet: orca-mgmt-subnet<br/>SA: orca-sa-jumphost<br/>(roles/container.developer)"]

    Jump -- "kubectl via --internal-ip<br/>(Master Authorized Network:<br/>192.168.10.2/32 ONLY)" --> CP["Private GKE Control Plane<br/>Endpoint: 172.16.0.2<br/>CIDR: 172.16.0.0/28<br/>Public Endpoint: Disabled"]

    subgraph VPC["Custom VPC: orca-build-vpc (us-central1-f)"]
        subgraph Sub["Subnet: orca-build-subnet"]
            Node["GKE Private Node (e2-medium, 1 node)<br/>Cluster: orca-cluster-352<br/>No External IP (Private Nodes)"]
            Pod["Deployment: hello-server (1/1 OK)<br/>Service: LoadBalancer (:8080)"]
            Node --> Pod
        end
    end

    CP --> Node
    Node -- "Attached Node SA:<br/>orca-private-cluster-262-sa" --> IAM["Least-Privilege IAM Bindings<br/>• roles/logging.logWriter<br/>• roles/monitoring.metricWriter<br/>• roles/monitoring.viewer<br/>• custom: orca_storage_editor_157"]
```

---

## Step-by-Step Solution (`gcloud` CLI + `kubectl` on `orca-jumphost`)

A complete, parameterized automation script is saved at [`scripts/setup-private-gke-cluster.sh`](./scripts/setup-private-gke-cluster.sh).

### Step 0: Discover Dynamic Lab Values (Cloud Shell)

```bash
export PROJECT_ID=$(gcloud config get-value project)
export ZONE=$(gcloud compute instances list --filter="name=orca-jumphost" --format="value(zone)")
export REGION=${ZONE%-*}
export JUMPHOST_IP=$(gcloud compute instances describe orca-jumphost --zone="$ZONE" --format="value(networkInterfaces[0].networkIP)")

gcloud iam service-accounts list
gcloud iam roles list --project="$PROJECT_ID"
```

*Discovered values:*
- `PROJECT_ID=qwiklabs-gcp-04-5e92232a7324`
- `ZONE=us-central1-f` | `REGION=us-central1`
- `JUMPHOST_IP=192.168.10.2`
- `SA_EMAIL=orca-private-cluster-262-sa@qwiklabs-gcp-04-5e92232a7324.iam.gserviceaccount.com`
- `CUSTOM_ROLE=projects/qwiklabs-gcp-04-5e92232a7324/roles/orca_storage_editor_157`
- `CLUSTER_NAME=orca-cluster-352`

---

### Tasks 1 & 2: Review Custom IAM Role & Verify Cluster Service Account

```bash
export SA_EMAIL="orca-private-cluster-262-sa@${PROJECT_ID}.iam.gserviceaccount.com"
export CUSTOM_ROLE_ID="orca_storage_editor_157"
export CUSTOM_ROLE="projects/${PROJECT_ID}/roles/${CUSTOM_ROLE_ID}"
export CLUSTER_NAME="orca-cluster-352"

# Task 1: Verify the 5 Cloud Storage permissions on the custom role
gcloud iam roles describe "$CUSTOM_ROLE_ID" --project="$PROJECT_ID"

# Task 2: Confirm dedicated cluster service account exists and is enabled
gcloud iam service-accounts describe "$SA_EMAIL"
```

---

### Task 3: Bind Built-In & Custom IAM Roles to the Cluster Service Account

```bash
for ROLE in \
  "roles/monitoring.viewer" \
  "roles/monitoring.metricWriter" \
  "roles/logging.logWriter" \
  "$CUSTOM_ROLE"
do
  gcloud projects add-iam-policy-binding "$PROJECT_ID" \
    --member="serviceAccount:${SA_EMAIL}" \
    --role="$ROLE" \
    --condition=None
done
```

*Note:* Passing `--condition=None` is required because the project IAM policy contains a conditional binding (`allow_only_curriculum_roles`), and project-level custom roles must use the full `projects/<PROJECT_ID>/roles/<ROLE_ID>` path rather than `roles/<ROLE_ID>`.

---

### Task 4: Create the Zonal GKE Standard Private Cluster (Cloud Shell)

```bash
gcloud container clusters create "$CLUSTER_NAME" \
  --zone="$ZONE" \
  --network="orca-build-vpc" \
  --subnetwork="orca-build-subnet" \
  --service-account="$SA_EMAIL" \
  --num-nodes=1 \
  --disk-type=pd-standard \
  --disk-size=50 \
  --enable-ip-alias \
  --enable-private-nodes \
  --enable-private-endpoint \
  --enable-master-authorized-networks \
  --master-ipv4-cidr="172.16.0.0/28" \
  --master-authorized-networks="${JUMPHOST_IP}/32"
```

*Console Verification:* Confirmed `orca-cluster-352` is `Running` in `us-central1-f` (Standard, Zonal, 1 node, private control plane endpoint `172.16.0.2`).

---

### Task 5: Connect via `orca-jumphost` and Deploy `hello-server`

SSH into `orca-jumphost` from Cloud Shell (do **not** run `gcloud auth login` inside the VM — use its pre-configured `orca-sa-jumphost` identity):

```bash
gcloud compute ssh orca-jumphost --zone="$ZONE"
```

Inside `orca-jumphost`:

```bash
export PROJECT_ID="qwiklabs-gcp-04-5e92232a7324"
export ZONE="us-central1-f"
export CLUSTER_NAME="orca-cluster-352"

sudo apt-get update && sudo apt-get install -y kubectl google-cloud-cli-gke-gcloud-auth-plugin
echo 'export USE_GKE_GCLOUD_AUTH_PLUGIN=True' >> ~/.bashrc
source ~/.bashrc

gcloud container clusters get-credentials "$CLUSTER_NAME" \
  --internal-ip \
  --project="$PROJECT_ID" \
  --zone="$ZONE"

kubectl create deployment hello-server --image=gcr.io/google-samples/hello-app:1.0
kubectl expose deployment hello-server --type=LoadBalancer --port=8080
kubectl get pods,svc
```

*Console Verification:* Confirmed under **Kubernetes Engine → Workloads** that `hello-server` Deployment is `OK` (`1/1` Pods) running on `orca-cluster-352`.

---

## Troubleshooting Notes & Lessons Learned

- **Exact Cluster Naming & Quota Cleanup:** An initial cluster was created as `orca-cluster-262` (matching the service account suffix), whereas the lab grader required `orca-cluster-352`. Deleting `orca-cluster-262` first (`gcloud container clusters delete ... --quiet`) released regional CPU/disk quota cleanly before creating `orca-cluster-352`.
- **Least-Privilege Separation (`Cloud Shell` vs. `orca-jumphost`):** Running `gcloud container clusters delete/create` from inside `orca-jumphost` failed because the VM uses `orca-sa-jumphost` (`roles/container.developer` only — intentionally scoped for `kubectl` workload deployment, not cluster lifecycle management). Exiting back to Cloud Shell (`roles/container.clusterAdmin`) resolved this immediately and demonstrated least privilege in action!
- **Custom Role Resource Path & IAM Conditions:** Project custom roles require `projects/<PROJECT_ID>/roles/<ROLE_ID>` (using `roles/...` throws `INVALID_ARGUMENT`), and `--condition=None` is mandatory whenever a project's IAM policy includes conditional bindings.
- **Private Control Plane Access (`--enable-private-endpoint` + `--internal-ip`):** With the public endpoint disabled, Cloud Shell cannot reach the Kubernetes API directly—you must connect from an authorized VM inside the VPC (`orca-jumphost` at `192.168.10.2/32`) with `--internal-ip` and `gke-gcloud-auth-plugin`.

---

## Key Proof Screenshots (Full 13-Image Set in [`./screenshots/`](./screenshots/README.md))

### Task 2 — Dedicated Cluster Service Account (`orca-private-cluster-262-sa`)
![Service Accounts List Highlighting orca-private-cluster-262-sa](./screenshots/04-task2-service-accounts-list-orca-sa.png)

### Task 3 — All 4 Least-Privilege IAM Roles Bound (`Logs Writer`, `Monitoring Metric Writer`, `Monitoring Viewer`, `orca_storage_editor_157`)
![IAM Bindings for Cluster and Jumphost Service Accounts](./screenshots/06-task3-iam-bindings-cluster-and-jumphost-sa.png)

### Task 4 — Private GKE Standard Cluster `orca-cluster-352` Running (`172.16.0.2`)
![GKE Cluster orca-cluster-352 Running Details](./screenshots/10-task4-gke-cluster-orca-cluster-352-running.png)

### Task 5 — `hello-server` Deployment Running (`1/1` OK) on `orca-cluster-352`
![GKE Workloads Showing hello-server OK on orca-cluster-352](./screenshots/12-task5-gke-workloads-hello-server-ok.png)

### Intermediate Skill Badge Earned!
![Implement Cloud Security Fundamentals on Google Cloud Skill Badge](./screenshots/13-skill-badge-completed.png)

👉 **[Browse all 13 step-by-step screenshots](./screenshots/README.md)**
