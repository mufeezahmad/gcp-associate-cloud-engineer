# Proof of Completion Screenshots — GSP321 Challenge Lab

Visual walkthrough of **Develop Your Google Cloud Network: Challenge Lab (`GSP321`)**:

| # | File | Description |
| :-: | :--- | :--- |
| 01 | [`01-task1-griffin-dev-vpc-subnets.png`](./01-task1-griffin-dev-vpc-subnets.png) | VPC Network details for `griffin-dev-vpc` showing `griffin-dev-wp` (`192.168.16.0/20`) and `griffin-dev-mgmt` (`192.168.32.0/20`) in `us-central1` (Task 1) |
| 02 | [`02-task2-griffin-prod-vpc-subnet-details.png`](./02-task2-griffin-prod-vpc-subnet-details.png) | Subnet details for `griffin-prod-wp` (`192.168.48.0/20`) inside `griffin-prod-vpc` (Task 2) |
| 03 | [`03-task4-cloud-sql-proxy-connection.png`](./03-task4-cloud-sql-proxy-connection.png) | Cloud Shell connecting to Cloud SQL MySQL instance `griffin-dev-db` via Cloud SQL Auth Proxy (Task 4) |
| 04 | [`04-task7-kubectl-wordpress-loadbalancer-ip.png`](./04-task7-kubectl-wordpress-loadbalancer-ip.png) | `kubectl get svc -A` confirming `wordpress` `LoadBalancer` service assigned external IP `34.121.149.111:80` (Task 7) |
| 05 | [`05-task7-wordpress-installer-live-browser.png`](./05-task7-wordpress-installer-live-browser.png) | Live browser verification at `http://34.121.149.111/wp-admin/install.php?step=1` rendering the WordPress installer (Task 7) |
| 06 | [`06-task8-monitoring-uptime-checks-console.png`](./06-task8-monitoring-uptime-checks-console.png) | Cloud Monitoring → Uptime checks page ready to create a new check (Task 8) |
| 07 | [`07-task8-create-uptime-check-target.png`](./07-task8-create-uptime-check-target.png) | Create Uptime Check wizard configuring HTTP URL target and 1-minute frequency (Task 8) |
| 08 | [`08-task8-create-uptime-check-review.png`](./08-task8-create-uptime-check-review.png) | Create Uptime Check review screen prior to naming and live testing (Task 8) |
| 09 | [`09-task8-uptime-check-test-200-ok.png`](./09-task8-uptime-check-test-200-ok.png) | Live test of `griffin-wordpress-uptime` confirming `Responded with "200 (OK)" in 1,765 ms` (Task 8) |
| 10 | [`10-task8-uptime-check-active-list.png`](./10-task8-uptime-check-active-list.png) | Uptime checks list showing `griffin-wordpress-uptime` active across global monitoring regions (Task 8) |
| 11 | [`11-task9-iam-permissions-grant-access.png`](./11-task9-iam-permissions-grant-access.png) | IAM & Admin permissions page showing `cloud-sql-proxy` SA and Grant access button (Task 9) |
| 12 | [`12-task9-iam-grant-monitoring-editor.png`](./12-task9-iam-grant-monitoring-editor.png) | Granting `Monitoring Editor` (`roles/monitoring.editor`) to second engineer `student-01-35a270ca74fe@qwiklabs.net` (Task 9) |
| 13 | [`13-task9-iam-monitoring-editor-verified.png`](./13-task9-iam-monitoring-editor-verified.png) | IAM permissions table confirming `Monitoring Editor` assigned to `student-01-35a270ca74fe@qwiklabs.net` (Task 9) |
