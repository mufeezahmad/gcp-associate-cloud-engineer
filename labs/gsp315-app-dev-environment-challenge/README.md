# GSP315 — Set Up an App Dev Environment on Google Cloud: Challenge Lab

![Lab ID](https://img.shields.io/badge/Lab_ID-GSP315-4285F4?style=flat-square&logo=google-cloud)
![Region](https://img.shields.io/badge/Region-us--east4-34A853?style=flat-square)
![Runtime](https://img.shields.io/badge/Runtime-Node.js_22-339933?style=flat-square&logo=node.js)
![Services](https://img.shields.io/badge/Services-GCS_%7C_Pub%2FSub_%7C_Cloud_Run_Functions_%7C_Eventarc_%7C_IAM-FBBC05?style=flat-square)

---

## Scenario Overview

As a junior cloud engineer at **Jooli Inc.**, I was assigned to configure the initial Google Cloud application development environment for a newly formed team building a photograph storage and organization app called **Memories**.

### Organizational Standards Applied
- **Region / Zone:** `us-east4` / `us-east4-a`
- **Networking:** Project VPCs
- **Naming Convention:** `team-resource`
- **Cost Governance:** Co-located regional resources and right-sized compute

### Lab Objectives
1. **Task 1:** Create a Regional Cloud Storage bucket in `us-east4` for photograph storage.
2. **Task 2:** Create a Pub/Sub topic (`topic-memories-653`) for downstream notifications.
3. **Task 3:** Deploy and test a 2nd-generation Cloud Run Function (`memories-thumbnail-creator`) triggered by Cloud Storage object creation to generate `64x64` thumbnails and publish to Pub/Sub.
4. **Task 4:** Revoke IAM access (`Viewer` role) for a previous cloud engineer.

---

## Architecture

```mermaid
flowchart LR
    A["Photo Upload<br/>(map.jpg)"] --> B["Cloud Storage Bucket<br/>Regional: us-east4"]
    B -- "Eventarc Trigger<br/>google.cloud.storage.object.v1.finalized" --> C["Cloud Run Function (2nd Gen)<br/>memories-thumbnail-creator<br/>Node.js 22 + Sharp"]
    C -- "1. Resizes to 64x64<br/>Saves map_64x64_thumbnail.jpg" --> B
    C -- "2. Publishes newFilename" --> D["Pub/Sub Topic<br/>topic-memories-653"]
    E["IAM & Admin"] -. "Revokes former engineer<br/>roles/viewer binding" .-> B
```

> **Note on Ephemeral Lab Identifiers:** Google Skills / Qwiklabs provisions a temporary GCP project and temporary student identities for each lab session. In the commands below, placeholders like `<PROJECT_ID>` and `<BUCKET_NAME>` are shown alongside the lab's exact resource names (`topic-memories-653`, `memories-thumbnail-creator`, `us-east4`).

---

## Task 1: Create a Regional Cloud Storage Bucket

### Objective
Create a **Regional** Cloud Storage bucket in **`us-east4`** (`<PROJECT_ID>-bucket`, e.g., `qwiklabs-gcp-01-ed774ef73f06-bucket`) to store uploaded photographs.

### Step-by-Step Solution (Google Cloud Console UI)
1. Open **Navigation menu → Cloud Storage → Buckets**.
2. Click **+ Create**.
3. Under **Name your bucket**, enter `<PROJECT_ID>-bucket` and click **Continue**.
4. Under **Choose where to store your data**:
   - **Location type:** `Region`
   - **Location:** `us-east4 (Northern Virginia)`
5. Under **Choose a storage class**, keep **Standard** (default).
6. Keep remaining defaults (confirm Public Access Prevention prompt if displayed) and click **Create**.

### Equivalent `gcloud` CLI Command
```bash
gcloud storage buckets create gs://<BUCKET_NAME> \
  --location=us-east4 \
  --default-storage-class=STANDARD
```

### Verification
- Bucket details page confirms **Location type: Region**, **Location: `us-east4`**, **Storage class: Standard**.
- Lab assessment: **Assessment Completed!**

---

## Task 2: Create a Pub/Sub Topic

### Objective
Create a Pub/Sub topic named **`topic-memories-653`** so the thumbnail Cloud Run Function can publish completion messages.

### Step-by-Step Solution (Google Cloud Console UI)
1. Open **Navigation menu → Pub/Sub → Topics**.
2. Click **+ Create topic**.
3. Set **Topic ID** to `topic-memories-653`.
4. Leave default settings (Google-managed encryption) and click **Create**.

### Equivalent `gcloud` CLI Command
```bash
gcloud pubsub topics create topic-memories-653
```

### Verification
- Topic `topic-memories-653` is listed as active under **Pub/Sub → Topics**.
- Lab assessment: **Assessment Completed!**

---

## Task 3: Create & Test the Thumbnail Cloud Run Function (2nd Gen)

### Objective
Deploy a **2nd-generation Cloud Run Function** named **`memories-thumbnail-creator`** in **`us-east4`** using **Node.js 22**, triggered whenever a new object is created in the Task 1 bucket. Test the pipeline by uploading an image (`map.jpg`) and confirming a `64x64` thumbnail (`map_64x64_thumbnail.jpg`) is generated.

### Source Code Deployed
- Function logic: [`src/index.js`](./src/index.js)
- Dependencies: [`src/package.json`](./src/package.json)

#### Key Design Detail — Infinite Loop Prevention
Because the function saves the new thumbnail (`*_64x64_thumbnail.*`) back into the **same bucket** that triggers it, saving the thumbnail fires the Cloud Storage trigger a second time! The code prevents an infinite loop with:
```js
if (fileName.search("64x64_thumbnail") === -1) {
  // Process original image and create thumbnail
} else {
  console.log(`gs://${bucketName}/${fileName} already has a thumbnail`);
}
```

### Step-by-Step Solution (Google Cloud Console UI)
1. Open **Navigation menu → Cloud Run** (or **Cloud Run functions**) and click **Write a function** / **Create function**.
2. Configure basics:
   - **Environment:** Cloud Run function (2nd generation)
   - **Function / Service name:** `memories-thumbnail-creator`
   - **Region:** `us-east4`
   - **Runtime:** `Node.js 22`
3. Configure the **Eventarc Trigger**:
   - Click **Add trigger → Cloud Storage trigger**.
   - **Event type:** `google.cloud.storage.object.v1.finalized` (On finalizing/creating file in the selected bucket).
   - **Bucket:** Select `<PROJECT_ID>-bucket`.
   - Accept prompts to enable required APIs and grant required IAM roles to service accounts:
     - *Eventarc Service Agent*
     - *Eventarc Event Receiver*
     - *Service Account Token Creator*
     - *Pub/Sub Publisher*
   - Click **Save trigger**.
4. Configure code:
   - Set **Entry point (Function to execute)** to `memories-thumbnail-creator`.
   - Paste [`src/index.js`](./src/index.js) into `index.js` and [`src/package.json`](./src/package.json) into `package.json`.
   - Click **Save and redeploy** (or **Deploy**).
5. Test the deployed pipeline:
   - Download the sample image (`https://storage.googleapis.com/cloud-training/gsp315/map.jpg`).
   - Open **Cloud Storage → Buckets → `<PROJECT_ID>-bucket`** and click **Upload → Upload files** to upload `map.jpg`.
   - Click **Refresh** after a few seconds and confirm **`map_64x64_thumbnail.jpg`** appears alongside `map.jpg`.

### Equivalent `gcloud` CLI Commands
```bash
# Deploy 2nd-gen Cloud Run Function from the src/ directory
gcloud functions deploy memories-thumbnail-creator \
  --gen2 \
  --runtime=nodejs22 \
  --region=us-east4 \
  --source=./src \
  --entry-point=memories-thumbnail-creator \
  --trigger-bucket=<BUCKET_NAME>

# Upload test image to trigger thumbnail creation
curl -O https://storage.googleapis.com/cloud-training/gsp315/map.jpg
gcloud storage cp map.jpg gs://<BUCKET_NAME>/

# Verify thumbnail appeared in the bucket
gcloud storage ls gs://<BUCKET_NAME>/
```

### Verification
- Function deployed cleanly in `us-east4` with an active Cloud Storage Eventarc trigger.
- Uploading `map.jpg` automatically generated `map_64x64_thumbnail.jpg` in the bucket and logged `Message published to topic-memories-653`.
- Lab assessment: **Assessment Completed!**

---

## Task 4: Remove the Previous Cloud Engineer's IAM Access

### Objective
Remove the former cloud engineer's (`roles/viewer`) access from the GCP project while preserving the active engineer's account.

### Step-by-Step Solution (Google Cloud Console UI)
1. Open **Navigation menu → IAM & Admin → IAM**.
2. Locate the previous cloud engineer's principal (assigned the **Viewer** role).
3. Click the **Edit principal** (pencil icon) on that row.
4. Click the **Delete role** (trash can icon) next to **Viewer**.
5. Click **Save**.

### Equivalent `gcloud` CLI Command
```bash
gcloud projects remove-iam-policy-binding <PROJECT_ID> \
  --member="user:<PREVIOUS_ENGINEER_EMAIL>" \
  --role="roles/viewer"
```

### Verification
- The former engineer no longer appears under **IAM & Admin → IAM** with `Viewer` access.
- Click **Check my progress** on Task 4 in the lab interface to reach **100 / 100**.

---

## Screenshots & Proof of Work

Place captured screenshots in [`./screenshots/`](./screenshots/README.md) and uncomment the links below once added:

<!--
![Bucket with Original and Thumbnail](./screenshots/01-bucket-thumbnail.png)
![Pub/Sub Topic Created](./screenshots/02-pubsub-topic.png)
![Cloud Run Function Deployed with Trigger](./screenshots/03-cloud-run-function.png)
![IAM Cleanup Completed](./screenshots/04-iam-cleanup.png)
![Lab 100/100 Completion Score](./screenshots/05-lab-score-100.png)
-->

---

## Troubleshooting Notes & Lessons Learned

- **IAM Propagation Delay:** When granting roles to Google-managed Service Agents (like Cloud Storage's Pub/Sub Publisher or Eventarc Service Agent), GCP may return a temporary permission denied error during deployment. Waiting 1–2 minutes and retrying resolves it.
- **Trigger Verification:** If a function deploys after an initial error, always check the **Triggers** tab on the Cloud Run service to ensure the Cloud Storage Eventarc trigger was properly saved.
- **Why Both Images Exist in the Bucket:** `map.jpg` is the original full-resolution upload; `map_64x64_thumbnail.jpg` is the lightweight 64×64 preview generated automatically for fast UI/gallery loading and proves the entire Eventarc → Cloud Run Function → Cloud Storage → Pub/Sub pipeline executed end-to-end.
