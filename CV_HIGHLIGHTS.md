# CV & LinkedIn Highlights — Google Cloud Associate Cloud Engineer

Use the sections below directly on your **CV / Resume**, **LinkedIn profile**, or during **technical interviews** to describe your hands-on Google Cloud work clearly and credibly.

---

## Resume Project Entry (Copy-Ready)

### Event-Driven Serverless Media Processing Pipeline | Google Cloud Platform (GCP)
*Hands-On Cloud Engineering Lab Portfolio — Associate Cloud Engineer Track* | [github.com/mufeezahmad/gcp-associate-cloud-engineer](https://github.com/mufeezahmad/gcp-associate-cloud-engineer)

- Architected and deployed an **event-driven serverless image processing pipeline** on Google Cloud using **Cloud Storage**, **Cloud Run Functions (2nd Gen, Node.js 22)**, **Eventarc**, and **Cloud Pub/Sub** in the `us-east4` region.
- Configured automated **Cloud Storage object-finalized triggers** to process uploaded JPEG/PNG files with `sharp`, generating `64x64` thumbnails with built-in loop-prevention logic and publishing completion events to a **Pub/Sub** topic.
- Managed **IAM security and service agent permissions** (Eventarc Service Agent, Eventarc Event Receiver, Service Account Token Creator, Pub/Sub Publisher) and enforced least-privilege access by revoking stale project roles.
- Documented repeatable **Google Cloud Console** and **`gcloud` CLI** deployment workflows alongside an educational cloud engineering glossary.

---

## Short Bullet Points (For a "Certifications / Training" Section)

- **Google Cloud Associate Cloud Engineer (In Progress — Get Certified Program):** Completing hands-on cloud infrastructure and application development labs covering Cloud Storage, Cloud Run Functions (2nd Gen), Eventarc, Pub/Sub, IAM, and `gcloud` CLI automation.
- Built and verified a real-time serverless thumbnail generator on GCP (`GSP315`), automating image resizing, bucket storage, Pub/Sub messaging, and IAM access remediation.

---

## Technical Skills / ATS Keywords Earned So Far

- **Cloud Platform:** Google Cloud Platform (GCP), Google Cloud Console, Cloud Shell, `gcloud` CLI
- **Serverless & Compute:** Cloud Run Functions (2nd Gen), Node.js 22, Event-Driven Architecture
- **Storage & Messaging:** Google Cloud Storage (Regional Buckets), Google Cloud Pub/Sub, Eventarc Triggers
- **Security & Governance:** Google Cloud IAM, Principle of Least Privilege, Service Accounts & Service Agents

---

## Interview Talking Point: "Tell me about something you built on GCP"

> *"As part of my Associate Cloud Engineer preparation, I set up a serverless photo-processing workflow for a simulated development team. I created a regional Cloud Storage bucket in `us-east4` and a Pub/Sub topic for downstream notifications, then deployed a 2nd-generation Cloud Run Function in Node.js 22 connected via an Eventarc trigger. Whenever a user uploads a photo, the function automatically downloads it, resizes it to a 64×64 thumbnail using Sharp, saves it back to the bucket, and publishes the thumbnail filename to Pub/Sub—while checking the filename so the thumbnail doesn't trigger an infinite loop. Finally, I audited the project's IAM bindings and removed a former engineer's Viewer permissions."*
