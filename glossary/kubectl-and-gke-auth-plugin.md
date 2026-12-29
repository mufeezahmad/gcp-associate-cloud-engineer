# `kubectl`, `--internal-ip` & `gke-gcloud-auth-plugin`

## Simple Explanation
- **`kubectl`** is the command-line remote control for Kubernetes—you use it to deploy apps (`kubectl create deployment`), expose them (`kubectl expose`), and check pod health (`kubectl get pods,svc`).
- **`gke-gcloud-auth-plugin`** is the modern authentication bridge that lets `kubectl` securely fetch short-lived Google Cloud OAuth tokens for GKE clusters.
- **`--internal-ip`** tells `gcloud container clusters get-credentials` to write the control plane's **private internal IP** (`172.16.0.2`) into `~/.kube/config` instead of looking for a public IP.

> **Why it matters:** On a private-endpoint GKE cluster, forgetting `--internal-ip` or skipping `google-cloud-cli-gke-gcloud-auth-plugin` causes `kubectl` to fail immediately when trying to reach the API server.

---

## Purpose
Enables secure, token-based Kubernetes cluster management from an authorized jumphost without ever exposing the cluster control plane to the public internet or storing static admin credentials.

---

## What It Does
- Installs `kubectl` and `google-cloud-cli-gke-gcloud-auth-plugin` on the management host (`orca-jumphost`) and exports `USE_GKE_GCLOUD_AUTH_PLUGIN=True`.
- Uses the jumphost VM's attached service account (`orca-sa-jumphost` with `roles/container.developer`)—no manual `gcloud auth login` needed.
- Creates Kubernetes **Deployments** (which manage Pods) and **LoadBalancer Services** (which route traffic to container ports like `:8080`).

---

## How I Used It in My Labs
In **Challenge Lab `GSP342`**:
- SSH'd into `orca-jumphost`, verified `kubectl` + `google-cloud-cli-gke-gcloud-auth-plugin`, and ran `gcloud container clusters get-credentials orca-cluster-352 --internal-ip --project=... --zone=us-central1-f`.
- Deployed `hello-server` (`gcr.io/google-samples/hello-app:1.0`), exposed it via `--type=LoadBalancer --port=8080`, and verified `1/1` `OK` pod status in GKE Workloads.
