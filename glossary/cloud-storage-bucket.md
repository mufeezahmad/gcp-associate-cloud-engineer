# Cloud Storage & Buckets

## Simple Explanation
Think of **Google Cloud Storage** as a giant, super-reliable online hard drive, and a **Bucket** as a top-level folder inside it where you keep your files (called **objects**)—such as photos, PDFs, videos, or backups.

> **Important rule:** Every bucket name must be **globally unique** across all of Google Cloud (just like a website domain name).

---

## Purpose
Buckets give your apps a safe, scalable place to store and serve unstructured files without worrying about running out of disk space or managing physical hard drives.

---

## What It Does
- **Stores objects (files):** You can upload, download, delete, or organize files of almost any size.
- **Controls where data lives (Location Type):**
  - **Regional:** Stored in one specific region (e.g., `us-east4`). Fastest and cheapest when your app/functions live in the same region.
  - **Dual-Region / Multi-Region:** Copied across multiple regions for wider global access and higher availability.
- **Controls cost (Storage Class):**
  - **Standard:** Best for files you access frequently (like active app photos).
  - **Nearline / Coldline / Archive:** Cheaper options for backups you rarely open.
- **Protects access:** Lets you keep files private by default or share them using IAM permissions.

---

## How I Used It in My Labs
In **Challenge Lab `GSP315` (Task 1)**:
- I created a **Regional** bucket in `us-east4` with the **Standard** storage class to store uploaded photographs for the *Memories* app.
- Later in **Task 3**, I uploaded `map.jpg` to this bucket, which automatically triggered a Cloud Run Function to save a resized `map_64x64_thumbnail.jpg` right back into the same bucket.
