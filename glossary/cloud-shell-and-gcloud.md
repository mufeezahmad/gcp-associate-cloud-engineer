# Cloud Shell & `gcloud` CLI

## Simple Explanation
There are two main ways to work in Google Cloud:
1. **Google Cloud Console (UI):** Clicking buttons and filling out forms in your web browser—great for learning and visual clarity.
2. **Cloud Shell & `gcloud` CLI:** A free, built-in Linux terminal right inside your browser with Google's command-line tool (`gcloud`) already installed and signed in.

---

## Purpose
The `gcloud` CLI lets cloud engineers create, inspect, update, and automate cloud resources in seconds using repeatable text commands—which is essential for real-world engineering and the Associate Cloud Engineer exam!

---

## What It Does
Common commands related to the tasks I have practiced so far:

```bash
# 1. Create a Regional Cloud Storage bucket in us-east4
gcloud storage buckets create gs://<BUCKET_NAME> --location=us-east4

# 2. Create a Pub/Sub topic
gcloud pubsub topics create topic-memories-653

# 3. Deploy a 2nd-gen Cloud Run Function triggered by Cloud Storage
gcloud functions deploy memories-thumbnail-creator \
  --gen2 \
  --runtime=nodejs22 \
  --region=us-east4 \
  --source=. \
  --entry-point=memories-thumbnail-creator \
  --trigger-bucket=<BUCKET_NAME>

# 4. Upload a test image to the bucket
gcloud storage cp map.jpg gs://<BUCKET_NAME>/

# 5. Remove a user's IAM role from the project
gcloud projects remove-iam-policy-binding <PROJECT_ID> \
  --member="user:<USER_EMAIL>" \
  --role="roles/viewer"
```

---

## How I Used It in My Labs
In **Challenge Lab `GSP315`**:
- I completed the tasks interactively through the **Google Cloud Console UI** to clearly understand every configuration screen, API prompt, and IAM permission, and documented the matching **`gcloud` CLI commands** alongside each task for automation practice and ACE exam preparation.
