# IAM Custom Roles & IAM Policy Conditions

## Simple Explanation
Think of **Predefined IAM Roles** like off-the-shelf keychains (e.g., *Storage Admin* gives you keys to every room in the building). A **Custom IAM Role** is a **custom-cut keychain** that holds *only* the exact 5 keys your app actually needs—nothing more!

And an **IAM Policy Condition** is a **rule attached to a role binding** (e.g., *"only allow modifying these specific roles"* or *"only allow access during business hours"*). When a project's IAM policy already contains conditional bindings, `gcloud` requires you to explicitly pass `--condition=None` when adding an unconditional binding.

> **Exam-critical syntax:** Predefined Google roles use `roles/<ROLE_NAME>`, whereas **project-level custom roles** MUST use the full resource path **`projects/<PROJECT_ID>/roles/<CUSTOM_ROLE_ID>`**—using `roles/...` returns `INVALID_ARGUMENT`.

---

## Purpose
Enforces the **Principle of Least Privilege** when no predefined role matches your exact security boundary, while IAM Conditions add fine-grained guardrails on who can grant or use permissions.

---

## What It Does
- Bundles a hand-picked list of granular permissions (for example, `storage.buckets.get`, `storage.objects.get`, `storage.objects.list`, `storage.objects.create`, `storage.objects.update`—without granting `storage.objects.delete` or bucket deletion).
- Scopes the custom role to a specific project or organization (`projects/<PROJECT_ID>/roles/...`).
- Works seamlessly with `gcloud projects add-iam-policy-binding ... --condition=None` to attach exact permissions to a dedicated service account.

---

## How I Used It in My Labs
In **Challenge Lab `GSP342`**:
- Inspected pre-created custom role `orca_storage_editor_157` via `gcloud iam roles describe` and verified its 5 Cloud Storage permissions.
- Bound `projects/qwiklabs-gcp-04-5e92232a7324/roles/orca_storage_editor_157` alongside `roles/logging.logWriter`, `roles/monitoring.metricWriter`, and `roles/monitoring.viewer` to `orca-private-cluster-262-sa` using `--condition=None` (required because the lab project had an `allow_only_curriculum_roles` IAM condition).
