# IAM, Principals & Roles

## Simple Explanation
**IAM** stands for **Identity and Access Management**. Think of it as the **security desk and badge system** of an office building:
- **Principal (Who):** A person, group, or service account (for example, `student-04-...@qwiklabs.net`).
- **Role (What they can do):** A bundle of permissions (for example, **Viewer** = can look at things but cannot change them; **Editor** = can create and change things; **Owner** = full control).
- **Resource (Where):** The project, bucket, or service the permission applies to.

---

## Purpose
To keep cloud projects secure using the **Principle of Least Privilege**—giving each person or service *only* the permissions they truly need, and removing access as soon as someone leaves a project.

---

## What It Does
- **Grants access:** Attaches specific roles to users or service accounts so they can perform their job.
- **Revokes access:** Removes roles when an employee leaves a team or no longer needs access.
- **Provides basic vs. predefined roles:**
  - *Basic roles* (`Viewer`, `Editor`, `Owner`) are broad.
  - *Predefined roles* (like `Pub/Sub Publisher` or `Storage Object Viewer`) are tightly scoped to a single service and are preferred in production.

---

## How I Used It in My Labs
In **Challenge Lab `GSP315` (Task 4)**:
- I audited the project's IAM page (**IAM & Admin → IAM**), found the previous cloud engineer's account (`Viewer` role), and removed their access so only active team members remain authorized on the project.
