# Cloud SQL & Cloud SQL Auth Proxy

## Simple Explanation
**Cloud SQL** is Google Cloud's fully managed relational database service for **MySQL, PostgreSQL, and SQL Server**—Google handles backups, patching, replication, and hardware so you only manage your databases and queries.

The **Cloud SQL Auth Proxy** is a **secure encrypted tunnel** that sits next to your application (often as a **sidecar container** inside a Kubernetes Pod). Instead of opening your database IP to the internet or manually managing SSL certificates, your app talks to `127.0.0.1:3306`, and the proxy authenticates via IAM and encrypts all traffic to Cloud SQL.

> **Security best practice:** In labs, the sidecar may mount a service account `key.json` Kubernetes Secret; in production GKE clusters, use **Workload Identity Federation for GKE** so pods authenticate automatically with short-lived tokens and zero static JSON keys.

---

## Purpose
Eliminates database administration overhead while providing encrypted, IAM-authenticated database connectivity from Cloud Shell, Compute Engine, or GKE pods.

---

## What It Does
- Provisions a managed MySQL 8.0 instance with a unique **Instance Connection Name** (`<PROJECT_ID>:<REGION>:<INSTANCE_NAME>`).
- Routes database traffic through the Cloud SQL Auth Proxy using the `cloud-sql-proxy` service account (`roles/cloudsql.client`).
- Works both interactively/non-interactively from Cloud Shell (`cloud-sql-proxy ... --port 3307`) and as a sidecar container in GKE deployments.

---

## How I Used It in My Labs
In **Challenge Lab `GSP321`**:
- Created MySQL 8.0 instance `griffin-dev-db` (`us-central1`), connected via background `cloud-sql-proxy` + `mysql` to initialize the `wordpress` database and `wp_user` privileges.
- Injected `griffin-dev-db`'s connection name into `wp-deployment.yaml` so the WordPress pod connected securely through the Cloud SQL Auth Proxy sidecar.
