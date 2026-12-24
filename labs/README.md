# Hands-On Google Cloud Labs

This folder documents each hands-on lab and challenge lab completed as part of the **Google Cloud Associate Cloud Engineer (ACE)** certification track.

Each lab folder includes:
- **Scenario & Objectives** (what problem needed to be solved)
- **Architecture Diagram** (how the GCP services connect)
- **Step-by-Step Solution** (Google Cloud Console UI steps + `gcloud` CLI equivalents)
- **Source Code (`src/`)** (any functions, scripts, or config files deployed)
- **Proof of Completion (`screenshots/`)** (verification screenshots & lab scores)

---

## Completed & Active Labs

| Lab ID | Lab Title | Course / Skill Badge | Key GCP Services | Status |
| :--- | :--- | :--- | :--- | :--- |
| **GSP315** | [Set Up an App Dev Environment on Google Cloud: Challenge Lab](./gsp315-app-dev-environment-challenge/README.md) | Set Up an App Dev Environment on Google Cloud | Cloud Storage, Pub/Sub, Cloud Run Functions (2nd Gen), Eventarc, IAM | Tasks 1–3 Verified (80/100); Task 4 Ready to Verify |

---

## Template for Adding Future Labs

When completing a new lab, create a new subfolder using the naming convention:
`labs/<lab-id>-<short-lab-name>/`

Include:
1. `README.md` — Scenario, architecture, tasks, steps taken, CLI commands, and lessons learned.
2. `src/` — Any code, Dockerfiles, YAML manifests, or Terraform files used.
3. `screenshots/` — Screenshots of deployed resources, logs, and the final `100/100` score / skill badge.
4. Update the table above and [`PROGRESS.md`](../PROGRESS.md), plus add any new GCP terms to [`glossary/`](../glossary/README.md).
