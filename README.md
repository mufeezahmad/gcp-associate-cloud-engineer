# Google Cloud Associate Cloud Engineer (ACE) — Hands-On Lab Portfolio

![Google Cloud](https://img.shields.io/badge/Google_Cloud-Associate_Cloud_Engineer-4285F4?style=for-the-badge&logo=google-cloud&logoColor=white)
![Status](https://img.shields.io/badge/Status-In_Progress-success?style=for-the-badge)
![Program](https://img.shields.io/badge/Program-Get_Certified_Program-34A853?style=for-the-badge)

A structured, hands-on portfolio documenting my journey toward the **Google Cloud Associate Cloud Engineer (ACE)** certification through Google's **Get Certified Program**.

This repository contains:
- **Hands-on Challenge Lab solutions** with real architecture diagrams, Cloud Console & `gcloud` CLI workflows, deployed source code, and verification notes.
- **Plain-English Cloud Glossary** with dedicated Markdown guides explaining every GCP concept encountered during the labs.
- **Living Progress Report** tracking completed courses, skill badges, lab scores, and key takeaways.
- **CV & Resume Highlights** summarizing practical cloud engineering skills demonstrated in live Google Cloud environments.

---

## Repository Structure

```text
.
├── README.md                                  # Portfolio overview & navigation
├── PROGRESS.md                                # Certification journey & lab progress tracker
├── CV_HIGHLIGHTS.md                           # Resume-ready bullet points & skill summary
├── glossary/                                  # Plain-English definitions for every GCP term
│   ├── README.md                              # Master glossary index
│   ├── cloud-storage-bucket.md
│   ├── pub-sub-topic.md
│   ├── cloud-run-function.md
│   ├── event-trigger-eventarc.md
│   ├── code-deployment-runtime.md
│   ├── iam-roles-and-principals.md
│   ├── service-accounts.md
│   ├── regions-and-zones.md
│   └── cloud-shell-and-gcloud.md
└── labs/                                      # Completed hands-on labs & code
    ├── README.md                              # Lab index & documentation template
    └── gsp315-app-dev-environment-challenge/  # Challenge Lab: Event-Driven Thumbnail Pipeline
        ├── README.md                          # Full walkthrough (Console UI + CLI)
        ├── src/
        │   ├── index.js                       # Node.js 22 Cloud Run Function (Sharp + Pub/Sub)
        │   └── package.json
        └── screenshots/                       # Proof-of-completion screenshots
```

---

## Featured Hands-On Project: Event-Driven Image Thumbnail Pipeline (`GSP315`)

Built in a live Google Cloud project as part of the **Set Up an App Dev Environment on Google Cloud: Challenge Lab**:

```mermaid
flowchart LR
    U["User Uploads Image<br/>(JPG / PNG)"] --> B["Cloud Storage Bucket<br/>(Regional: us-east4)"]
    B -- "Eventarc Trigger<br/>(object.v1.finalized)" --> F["Cloud Run Function (2nd Gen)<br/>memories-thumbnail-creator<br/>(Node.js 22 + Sharp)"]
    F -- "Saves 64x64 Thumbnail<br/>(*_64x64_thumbnail.*)" --> B
    F -- "Publishes Filename Message" --> P["Pub/Sub Topic<br/>topic-memories-653"]
    IAM["IAM Access Control<br/>(Least Privilege Cleanup)"] -. "Audits & Secures Project" .-> B
```

### What I Built & Verified
- Provisioned a **Regional Cloud Storage bucket** in `us-east4` for photo storage.
- Created a **Cloud Pub/Sub topic** (`topic-memories-653`) for asynchronous downstream notifications.
- Deployed a **2nd-generation Cloud Run Function** (`memories-thumbnail-creator`) on **Node.js 22** with an **Eventarc Cloud Storage trigger** and configured required IAM service agent permissions.
- Tested the end-to-end serverless pipeline by uploading a sample image (`map.jpg`) and confirming automatic creation of `map_64x64_thumbnail.jpg` plus Pub/Sub message publishing (with infinite-loop prevention).
- Applied **IAM least-privilege hygiene** by revoking a former engineer's `Viewer` role from the project.

👉 **[Read the full lab walkthrough & source code](./labs/gsp315-app-dev-environment-challenge/README.md)**

---

## Quick Navigation

| Resource | Description |
| :--- | :--- |
| **[Progress Report](./PROGRESS.md)** | Track completed labs, courses, weekly milestones, and how each task was completed |
| **[Plain-English GCP Glossary](./glossary/README.md)** | Easy-to-understand `.md` reference for every Google Cloud term used so far |
| **[Hands-On Labs](./labs/README.md)** | Detailed lab scenarios, step-by-step solutions (UI + CLI), code, and screenshots |
| **[CV Highlights](./CV_HIGHLIGHTS.md)** | Ready-to-use resume bullets and technical skills mapped to real lab work |

---

## Core Google Cloud Skills Practiced So Far

- **Storage:** Cloud Storage (Regional buckets, Standard storage class, object upload & verification)
- **Serverless & Compute:** Cloud Run Functions (2nd Generation), Node.js 22 runtime, entry point configuration
- **Messaging & Eventing:** Cloud Pub/Sub topics, Eventarc triggers (`google.cloud.storage.object.v1.finalized`)
- **Security & Governance:** Identity and Access Management (IAM), principal role removal, service account/agent permissions
- **Operations:** Google Cloud Console UI, Cloud Shell, `gcloud` CLI, Cloud Logging verification
