# Proof of Completion Screenshots — GSP313 Challenge Lab

Complete 18-screenshot visual walkthrough of **Implement Load Balancing on Compute Engine: Challenge Lab (`GSP313`)**:

| # | File | Description |
| :-: | :--- | :--- |
| 01 | [`01-course-overview-load-balancing-curriculum.png`](./01-course-overview-load-balancing-curriculum.png) | Google Skills curriculum for *Implementing Cloud Load Balancing for Compute Engine* |
| 02 | [`02-task1-create-vm-instance-gui.png`](./02-task1-create-vm-instance-gui.png) | Compute Engine Create Instance GUI (`web1` in `us-east4`) |
| 03 | [`03-task1-web1-instance-staging-details.png`](./03-task1-web1-instance-staging-details.png) | `web1` VM details staging in `us-east4-c` |
| 04 | [`04-task1-web1-web2-web3-running.png`](./04-task1-web1-web2-web3-running.png) | Compute Engine VM list confirming `web1`, `web2`, and `web3` all `RUNNING` in `us-east4-c` |
| 05 | [`05-task2-reserve-static-ip-network-lb-ip-1.png`](./05-task2-reserve-static-ip-network-lb-ip-1.png) | Reserving Regional Premium IPv4 static external IP `network-lb-ip-1` in `us-east4` |
| 06 | [`06-task2-static-ip-reserved-list.png`](./06-task2-static-ip-reserved-list.png) | VPC IP addresses list highlighting reserved static IP `network-lb-ip-1` (`136.107.56.128`) |
| 07 | [`07-task2-network-lb-www-pool-active.png`](./07-task2-network-lb-www-pool-active.png) | Load balancing list showing `www-pool` Passthrough Network Load Balancer active in `us-east4` |
| 08 | [`08-task2-www-pool-details-healthy-backends.png`](./08-task2-www-pool-details-healthy-backends.png) | `www-pool` details showing `136.107.56.128:80`, `basic-check`, and `web1`–`web3` all healthy |
| 09 | [`09-task3-choose-application-load-balancer-gui.png`](./09-task3-choose-application-load-balancer-gui.png) | Load Balancer creation wizard comparing Application Load Balancer (HTTP/HTTPS) vs. Network Load Balancer (TCP/UDP/SSL) |
| 10 | [`10-task3-instance-template-lb-backend-template.png`](./10-task3-instance-template-lb-backend-template.png) | Instance templates list showing `lb-backend-template` (`e2-medium`, `debian-12`) in use by `lb-backend-group` |
| 11 | [`11-task3-instance-template-basic-config.png`](./11-task3-instance-template-basic-config.png) | `lb-backend-template` configuration details (`e2-medium`, attached to `lb-backend-group`) |
| 12 | [`12-task3-instance-template-allow-health-check-tag.png`](./12-task3-instance-template-allow-health-check-tag.png) | `lb-backend-template` highlighting network tag `allow-health-check` and `debian-12` boot disk |
| 13 | [`13-task3-create-managed-instance-group-gui.png`](./13-task3-create-managed-instance-group-gui.png) | Managed Instance Group (stateless) creation screen using `lb-backend-template` |
| 14 | [`14-task3-firewall-rules-lb-and-health-check.png`](./14-task3-firewall-rules-lb-and-health-check.png) | Firewall policies highlighting `fw-allow-health-check` (`allow-health-check`) and `www-firewall-network-lb` (`network-lb-tag`) |
| 15 | [`15-task3-fw-allow-health-check-details-and-mig-vms.png`](./15-task3-fw-allow-health-check-details-and-mig-vms.png) | `fw-allow-health-check` details showing Google probe ranges (`130.211.0.0/22`, `35.191.0.0/16`) applied to MIG VMs `lb-backend-group-01p1` & `lb-backend-group-8jcz` |
| 16 | [`16-task3-both-load-balancers-healthy.png`](./16-task3-both-load-balancers-healthy.png) | Load balancing overview showing **both** `web-map-http` (Application HTTP) and `www-pool` (Network TCP) healthy |
| 17 | [`17-task3-http-lb-web-map-http-details.png`](./17-task3-http-lb-web-map-http-details.png) | `web-map-http` details showing global frontend `34.149.84.178:80`, backend `web-backend-service`, and `http-basic-check` |
| 18 | [`18-task3-browser-test-page-served-from-mig.png`](./18-task3-browser-test-page-served-from-mig.png) | Live browser test at `http://34.149.84.178` returning `Page served from: lb-backend-group-8jcz` |
