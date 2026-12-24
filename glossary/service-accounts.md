# Service Accounts & Service Agents

## Simple Explanation
Humans sign into Google Cloud with an email and password. **Programs and Google Cloud services** cannot type a password—so instead, they use a **Service Account** (a robot/machine identity).

A **Service Agent** is a special, Google-managed service account created automatically so one Google Cloud service (like Cloud Storage or Eventarc) has permission to talk to another service (like Pub/Sub or Cloud Run).

---

## Purpose
To let automated cloud services securely authenticate and interact with each other without sharing human user credentials or hardcoding passwords in code.

---

## What It Does
- Gives your Cloud Run Function an identity so it can download from Cloud Storage, write back thumbnails, and publish to Pub/Sub.
- Uses specific IAM roles to connect event pipelines:
  - **Pub/Sub Publisher:** Lets Cloud Storage send change notifications to Pub/Sub/Eventarc.
  - **Eventarc Service Agent & Eventarc Event Receiver:** Lets Eventarc receive and deliver events to your Cloud Run Function.
  - **Service Account Token Creator:** Lets Eventarc create short-lived security tokens to invoke your function securely.
- **Note on propagation:** When you grant a new role to a Service Agent, Google Cloud can take 1–2 minutes to propagate the permission across systems.

---

## How I Used It in My Labs
In **Challenge Lab `GSP315` (Task 3)**:
- While configuring the Cloud Storage Eventarc trigger for `memories-thumbnail-creator`, I enabled the required APIs and granted the prompted service agent roles (Eventarc Service Agent, Eventarc Event Receiver, Service Account Token Creator, and Pub/Sub Publisher) so Cloud Storage could securely trigger the function.
