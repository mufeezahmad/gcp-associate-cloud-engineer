# Kubernetes Secrets & PersistentVolumeClaims (PVCs)

## Simple Explanation
Containers are **ephemeral** (temporary)—if a Pod restarts or crashes, any files saved inside the container vanish, and you should never hardcode database passwords inside container images.

Kubernetes solves both problems with two core objects:
- **Secret:** A secure vault inside the cluster that stores sensitive data (like database passwords or `key.json` credentials) and injects them into Pods as environment variables or mounted files.
- **PersistentVolumeClaim (PVC):** A request for durable external disk storage (backed by a Compute Engine Persistent Disk on GKE) that survives Pod restarts and upgrades.

> **Real-world analogy:** A Secret is a **locked safe** for your passwords, and a PVC is an **external hard drive** plugged into your computer so your files stay safe even if you swap out the computer.

---

## Purpose
Decouples sensitive credentials and stateful application data (like WordPress uploads and themes) from stateless, replaceable container images.

---

## What It Does
- Creates Secrets declaratively via YAML (`wp-env.yaml`) or imperatively from files (`kubectl create secret generic cloudsql-instance-credentials --from-file=key.json`).
- Dynamically provisions a Compute Engine Persistent Disk when a PVC is applied in GKE and mounts it into the WordPress container.

---

## How I Used It in My Labs
In **Challenge Lab `GSP321`**:
- Configured `wp_user` and `stormwind_rules` inside `wp-env.yaml` and applied it to `griffin-dev` to create WordPress database Secrets and a PersistentVolumeClaim.
- Created the `cloudsql-instance-credentials` Secret from `key.json` so the Cloud SQL Auth Proxy sidecar could authenticate to `griffin-dev-db`.
