# Event Trigger & Eventarc

## Simple Explanation
An **Event** is something that happens in your cloud project—for example, *"a new file was uploaded to a bucket"* or *"a new message arrived."*

An **Event Trigger** is the rule that says: **"When X happens, automatically run Y."**

**Eventarc** is Google Cloud's delivery service (the messenger) that watches for those events and reliably delivers them to your Cloud Run Function.

> **Real-world analogy:** If your Cloud Run Function is a doorbell chime, the **Event** is someone pressing the button, and **Eventarc** is the wire carrying the signal to make it ring.

---

## Purpose
To build **event-driven systems** where cloud services react automatically in real time instead of having a program constantly ask *"Is there a new file yet? Is there a new file yet?"*

---

## What It Does
- **Watches a specific source:** Such as a Cloud Storage bucket or a Pub/Sub topic.
- **Filters by event type:** For example, `google.cloud.storage.object.v1.finalized` means *"only trigger when a new object has finished uploading (or overwriting) in this bucket."*
- **Passes event details as data:** Sends a JSON payload (`cloudEvent.data`) to your function containing the bucket name (`event.bucket`) and filename (`event.name`).

---

## How I Used It in My Labs
In **Challenge Lab `GSP315` (Task 3)**:
- I attached a **Cloud Storage Eventarc trigger** (`google.cloud.storage.object.v1.finalized`) to my `memories-thumbnail-creator` function pointing at the project's photo bucket.
- Uploading `map.jpg` fired the trigger automatically and passed `{ bucket, name: "map.jpg" }` into my function.
