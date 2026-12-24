# Cloud Run Function (2nd Generation)

## Simple Explanation
A **Cloud Run Function** is a small piece of code that lives in the cloud and **only wakes up when something needs it**.

Think of it like a **motion-sensor light**:
- You do not pay to keep it running 24/7.
- When someone walks by (an event happens), it turns on instantly, does its job, and turns back off.

This model is called **Serverless**—Google handles all the underlying computers, scaling, and OS updates automatically.

---

## Purpose
To run focused tasks automatically (like resizing an image, processing a form, or sending a notification) without creating, configuring, or paying for an always-on Virtual Machine (VM).

---

## What It Does
- **Runs your code on demand:** Executes automatically when triggered by an HTTP request or a cloud event (like a file upload).
- **Scales automatically:** If 1 photo is uploaded, it runs once; if 1,000 photos are uploaded at once, Google spins up enough copies to handle them all, then scales back down to zero.
- **Why "2nd Generation"?** 2nd-gen functions run directly on top of **Cloud Run** and **Eventarc**, giving faster performance, longer timeouts, better concurrency, and support for many more Google Cloud event triggers than 1st-gen functions.

---

## How I Used It in My Labs
In **Challenge Lab `GSP315` (Task 3)**:
- I created a **2nd-generation Cloud Run Function** named `memories-thumbnail-creator` in `us-east4` using **Node.js 22**.
- Whenever a photo was uploaded to the bucket, the function automatically downloaded it, resized it into a `64x64` thumbnail using the `sharp` library, saved the thumbnail back to the bucket, and notified Pub/Sub.
- To avoid an **infinite loop** (since saving the thumbnail is also a file upload!), the code checks whether `"64x64_thumbnail"` is already in the filename and skips it if so.
