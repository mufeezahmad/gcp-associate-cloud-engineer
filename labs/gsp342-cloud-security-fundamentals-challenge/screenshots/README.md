# Proof of Completion Screenshots — GSP342 Challenge Lab

Complete 13-screenshot visual walkthrough of **Implement Cloud Security Fundamentals on Google Cloud: Challenge Lab (`GSP342`)**:

| # | File | Description |
| :-: | :--- | :--- |
| 01 | [`01-course-overview-cloud-security-fundamentals.png`](./01-course-overview-cloud-security-fundamentals.png) | Google Skills course overview for *Implement Cloud Security Fundamentals on Google Cloud* (Intermediate) |
| 02 | [`02-course-curriculum-security-labs.png`](./02-course-curriculum-security-labs.png) | Course curriculum covering IAM, Custom Roles, Service Accounts, VPC Peering, IAP, Cloud KMS, Private GKE, and `GSP342` |
| 03 | [`03-task1-iam-roles-console-overview.png`](./03-task1-iam-roles-console-overview.png) | IAM & Admin → Roles view contrasting Predefined and Custom roles (Task 1) |
| 04 | [`04-task2-service-accounts-list-orca-sa.png`](./04-task2-service-accounts-list-orca-sa.png) | IAM & Admin → Service Accounts highlighting `orca-private-cluster-262-sa` (Enabled) and `orca-sa-jumphost` (Task 2) |
| 05 | [`05-task2-service-account-details-orca-sa.png`](./05-task2-service-account-details-orca-sa.png) | Service account details for `orca-private-cluster-262-sa` confirming status and unique ID (Task 2) |
| 06 | [`06-task3-iam-bindings-cluster-and-jumphost-sa.png`](./06-task3-iam-bindings-cluster-and-jumphost-sa.png) | IAM Permissions table showing all 4 roles bound to `orca-private-cluster-262-sa` and `Kubernetes Engine Developer` on `orca-sa-jumphost` (Task 3) |
| 07 | [`07-task3-iam-edit-access-four-roles.png`](./07-task3-iam-edit-access-four-roles.png) | IAM Edit Access panel verifying `Logs Writer`, `Monitoring Metric Writer`, `Monitoring Viewer`, and `orca_storage_editor_157` (Task 3) |
| 08 | [`08-task4-cloud-shell-iam-and-cluster-create.png`](./08-task4-cloud-shell-iam-and-cluster-create.png) | Cloud Shell showing conditional IAM policy output and `gcloud container clusters create` with private nodes/endpoint & `/32` master authorized network (Task 4) |
| 09 | [`09-task4-cloud-shell-cluster-provisioning-status.png`](./09-task4-cloud-shell-cluster-provisioning-status.png) | Cloud Shell monitoring GKE `CREATE_CLUSTER` operation status (`PROVISIONING` / `RUNNING`) (Task 4) |
| 10 | [`10-task4-gke-cluster-orca-cluster-352-running.png`](./10-task4-gke-cluster-orca-cluster-352-running.png) | Kubernetes Engine cluster overview confirming `orca-cluster-352` is `Running` (Standard, Zonal `us-central1-f`, 1 node, private endpoint `172.16.0.2`) (Task 4) |
| 11 | [`11-task5-ssh-in-browser-orca-jumphost.png`](./11-task5-ssh-in-browser-orca-jumphost.png) | SSH session inside `orca-jumphost` used to run internal `kubectl` commands against the private control plane (Task 5) |
| 12 | [`12-task5-gke-workloads-hello-server-ok.png`](./12-task5-gke-workloads-hello-server-ok.png) | Kubernetes Engine → Workloads confirming `hello-server` Deployment is `OK` (`1/1` Pods) on `orca-cluster-352` (Task 5) |
| 13 | [`13-skill-badge-completed.png`](./13-skill-badge-completed.png) | Google Skills confirmation earning the intermediate **Implement Cloud Security Fundamentals on Google Cloud** Skill Badge |
