# Cloud Monitoring Uptime Checks

## Simple Explanation
A **Cloud Monitoring Uptime Check** is like a **24/7 global robot** that visits your website every minute from multiple continents (North America, South America, Europe, Asia Pacific) and checks whether it responds with **`200 OK`**.

If your website goes down or starts returning errors, Cloud Monitoring immediately flags the failure and can trigger an **Alerting Policy** (email, SMS, Slack, PagerDuty) so engineers know before customers do!

> **Exam-critical IAM role:** Granting **`roles/monitoring.editor`** gives an engineer read/write access to create dashboards, uptime checks, and alerting policies—without giving them permission to modify VMs, GKE clusters, or IAM.

---

## Purpose
Provides continuous external availability monitoring and proactive alerting for public web apps, APIs, and Load Balancers.

---

## What It Does
- Sends periodic HTTP/HTTPS/TCP probes (e.g., every 1 minute) from Google's global probe locations to a URL, IP address, or GCP resource.
- Supports a built-in **Test** button before saving to verify live latency and status code (e.g., `Responded with "200 (OK)" in 1,765 ms`).
- Pairs with IAM role delegation (`roles/monitoring.editor`) so team members can manage observability independently.

---

## How I Used It in My Labs
In **Challenge Lab `GSP321`**:
- Created HTTP Uptime Check `griffin-wordpress-uptime` targeting the WordPress GKE LoadBalancer (`http://34.121.149.111/`), verified `200 (OK)` in `1,765 ms`, and delegated `roles/monitoring.editor` to the second engineer via `gcloud projects add-iam-policy-binding ... --condition=None`.
