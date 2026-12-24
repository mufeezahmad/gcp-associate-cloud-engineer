# Certification Progress Report — Google Cloud Associate Cloud Engineer (ACE)

**Candidate:** Mufeez Ahmad  
**Track:** Google Cloud Associate Cloud Engineer (ACE) — *Get Certified Program*  
**Last Updated:** December 24, 2026  

---

## 1. Program & Course Tracker

| Stage / Week | Course / Skill Badge | Priority | Status | Notes |
| :--- | :--- | :--- | :--- | :--- |
| Week 1 | Program Kickoff, Exam Guide Review Session 1 & Google Skills Activation | Required | Completed | Activated Google Skills credits and reviewed the ACE Exam Guide |
| Week 2 | **Set Up an App Dev Environment on Google Cloud** (Skill Badge) | Required (★) | In Progress (Final Task) | Completed Tasks 1–3 (80/100) in Challenge Lab `GSP315`; Task 4 IAM removal ready to verify |
| Week 2 | **Essential Google Cloud Infrastructure: Foundation** | Recommended | Up Next | Core networking, VMs, IAM, and storage foundations |
| Ongoing | Exam Guide Review Sessions (6 live trainer-led sessions) | Required | In Progress | Attending weekly trainer sessions and reviewing sample questions |

---

## 2. Completed Hands-On Labs Log

### Lab 1: Set Up an App Dev Environment on Google Cloud: Challenge Lab (`GSP315`)
- **Skill Badge:** Set Up an App Dev Environment on Google Cloud
- **Difficulty:** Introductory Challenge Lab (no step-by-step instructions provided by lab; solved independently using Console UI and Cloud concepts)
- **Region Used:** `us-east4` (Northern Virginia)
- **Scenario:** Acted as a junior cloud engineer at *Jooli Inc.* setting up the initial application development infrastructure for a photo-management team (*Memories*).

#### Summary of What I Did & How I Did It

| Task | Objective | How I Solved It | Verification / Status |
| :--- | :--- | :--- | :--- |
| **Task 1** | Create a Regional Cloud Storage bucket in `us-east4` | Used Google Cloud Console (**Cloud Storage → Buckets → Create**), named the bucket per lab spec (`<PROJECT_ID>-bucket`), selected **Region → `us-east4`**, Standard storage class, and default access controls. | Passed (`Check my progress` completed) |
| **Task 2** | Create a Pub/Sub topic (`topic-memories-653`) | Navigated to **Pub/Sub → Topics → Create topic**, created `topic-memories-653` with Google-managed encryption. | Passed (`Check my progress` completed) |
| **Task 3** | Build & test a 2nd-Gen Cloud Run Function (`memories-thumbnail-creator`) | Opened **Cloud Run Functions**, configured 2nd-gen runtime **Node.js 22** in `us-east4`, added an **Eventarc Cloud Storage trigger** (`object.v1.finalized`) on the bucket, enabled required APIs & service account IAM roles (Eventarc Service Agent, Eventarc Event Receiver, Service Account Token Creator, Pub/Sub Publisher), set entry point to `memories-thumbnail-creator`, deployed `index.js` + `package.json` using `sharp`, and tested by uploading `map.jpg` to verify `map_64x64_thumbnail.jpg` was generated and published to Pub/Sub. | Passed (`Check my progress` completed — 80/100) |
| **Task 4** | Remove previous cloud engineer's IAM access | Navigated to **IAM & Admin → IAM**, located the former engineer's principal (`Viewer` role), edited the principal, deleted the `Viewer` role binding, and saved. | Pending final `Check my progress` click (for 100/100) |

👉 **[Full Lab Documentation & Code](./labs/gsp315-app-dev-environment-challenge/README.md)**

---

## 3. Key Technical Takeaways So Far

1. **Event-Driven Serverless Architecture:** Learned how Cloud Storage, Eventarc, Cloud Run Functions (2nd Gen), and Pub/Sub connect together without managing any servers or VMs.
2. **Preventing Infinite Loops in Storage Triggers:** Understood why the function checks `fileName.search("64x64_thumbnail") === -1` before processing—because writing the thumbnail back to the *same* bucket triggers the function a second time!
3. **IAM & Service Agent Permissions:** Learned that 2nd-gen Cloud Run Functions rely on Eventarc and specific service agents (like Eventarc Service Agent and Pub/Sub Publisher) and that IAM changes can take 1–2 minutes to propagate.
4. **Principle of Least Privilege:** Practiced revoking stale user access (`roles/viewer`) during team offboarding to keep cloud projects secure.
5. **Regional Consistency & Cost Awareness:** Followed organizational standards by co-locating the bucket and function in `us-east4` to reduce latency and cross-region transfer costs.

---

## 4. Next Planned Milestones

- [ ] Verify Task 4 in `GSP315` (reach 100/100) and earn the **Set Up an App Dev Environment on Google Cloud** Skill Badge.
- [ ] Add completion screenshots and skill badge proof to `labs/gsp315-app-dev-environment-challenge/screenshots/`.
- [ ] Complete **Essential Google Cloud Infrastructure: Foundation** labs and document them under `labs/`.
- [ ] Expand the `glossary/` with VPC networking, Compute Engine, Cloud Monitoring, and Kubernetes Engine (GKE) terms as new labs are completed.
- [ ] Practice `gcloud` CLI equivalents alongside Console UI steps for exam readiness.
