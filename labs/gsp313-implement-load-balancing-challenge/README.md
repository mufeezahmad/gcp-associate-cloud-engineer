# GSP313 — Implement Load Balancing on Compute Engine: Challenge Lab

![Lab ID](https://img.shields.io/badge/Lab_ID-GSP313-4285F4?style=flat-square&logo=google-cloud)
![Region](https://img.shields.io/badge/Region-us--east4-34A853?style=flat-square)
![Zone](https://img.shields.io/badge/Zone-us--east4--c-34A853?style=flat-square)
![Services](https://img.shields.io/badge/Services-Compute_Engine_%7C_Network_LB_%7C_HTTP_ALB_%7C_MIG_%7C_Health_Checks-FBBC05?style=flat-square)

---

## Scenario Overview

As a junior cloud engineer supporting Compute Engine web infrastructure on Google Cloud's `default` VPC network, I built and validated **both** major Google Cloud load balancing patterns side-by-side:
1. **Task 1 — Web Server Fleet & Firewall:** Provisioned three Apache web server VMs (`web1`, `web2`, `web3` — `e2-small`, Debian 12, `us-east4-c`) with automated startup scripts and tag-based HTTP ingress (`www-firewall-network-lb`).
2. **Task 2 — Regional Passthrough Network Load Balancer (L4):** Reserved a regional static external IP (`network-lb-ip-1`), configured an HTTP health check (`basic-check`) and target pool (`www-pool`) across `web1`–`web3`, and exposed port 80 via a regional forwarding rule (`www-rule`).
3. **Task 3 — Global External HTTP Application Load Balancer (L7):** Built an instance template (`lb-backend-template`, `e2-medium`), a Managed Instance Group (`lb-backend-group`, 2 instances), a Google health-check probe firewall (`fw-allow-health-check` for `130.211.0.0/22` and `35.191.0.0/16`), a global static IP (`lb-ipv4-1`), health check (`http-basic-check`), backend service (`web-backend-service`), URL map (`web-map-http`), target HTTP proxy (`http-lb-proxy`), and global forwarding rule (`http-content-rule`), then verified live browser traffic returning `Page served from: lb-backend-group-8jcz`.

---

## Architecture Comparison (Layer 4 vs. Layer 7)

```mermaid
flowchart TB
    Internet["Public Internet<br/>(HTTP :80)"]

    subgraph L4["Task 2: Regional Passthrough Network Load Balancer (Layer 4 TCP)"]
        IP1["Regional Static IP<br/>network-lb-ip-1<br/>(us-east4)"] --> FR1["Forwarding Rule<br/>www-rule (:80)"]
        FR1 --> TP["Target Pool: www-pool<br/>(Health Check: basic-check)"]
        TP --> W1["web1 (e2-small)<br/>Tag: network-lb-tag"]
        TP --> W2["web2 (e2-small)<br/>Tag: network-lb-tag"]
        TP --> W3["web3 (e2-small)<br/>Tag: network-lb-tag"]
    end

    subgraph L7["Task 3: Global External HTTP Application Load Balancer (Layer 7 HTTP)"]
        IP2["Global Static IP<br/>lb-ipv4-1"] --> FR2["Global Forwarding Rule<br/>http-content-rule (:80)"]
        FR2 --> Proxy["Target HTTP Proxy<br/>http-lb-proxy"]
        Proxy --> URL["URL Map<br/>web-map-http"]
        URL --> BS["Backend Service<br/>web-backend-service<br/>(Health Check: http-basic-check)"]
        BS --> MIG["Managed Instance Group<br/>lb-backend-group (Size: 2, e2-medium)<br/>Template: lb-backend-template<br/>Tag: allow-health-check"]
    end

    Probes["Google Health Check Probes<br/>130.211.0.0/22 & 35.191.0.0/16"] -- "fw-allow-health-check (tcp:80)" --> MIG
    Internet --> IP1
    Internet --> IP2
```

---

## Step-by-Step Solution (`gcloud` CLI + Console Verification)

A complete, ready-to-run automation script is saved at [`scripts/setup-load-balancers.sh`](./scripts/setup-load-balancers.sh).

### Task 1: Create Three Apache Web Server VMs & Firewall Rule

```bash
set +H  # Disable Bash '!' history expansion for #!/bin/bash shebangs
export REGION="us-east4"
export ZONE="us-east4-c"
export IMAGE_FAMILY="debian-12"

# Create web1, web2, web3 with file-based Apache startup scripts
for i in 1 2 3; do
  cat <<EOF > /tmp/startup-web${i}.sh
#!/bin/bash
apt-get update
apt-get install -y apache2
systemctl restart apache2
echo "<h3>Web Server: web${i}</h3>" > /var/www/html/index.html
EOF

  gcloud compute instances create web${i} \
    --zone="$ZONE" \
    --machine-type=e2-small \
    --tags=network-lb-tag \
    --image-family="$IMAGE_FAMILY" \
    --image-project=debian-cloud \
    --metadata-from-file=startup-script=/tmp/startup-web${i}.sh
done

# Allow HTTP (tcp/80) to tagged web servers
gcloud compute firewall-rules create www-firewall-network-lb \
  --target-tags=network-lb-tag \
  --allow=tcp:80
```

---

### Task 2: Configure the Regional Network Load Balancer (L4 Passthrough)

```bash
# 1. Reserve regional static IPv4 address
gcloud compute addresses create network-lb-ip-1 --region="$REGION"

# 2. Create legacy HTTP health check and target pool
gcloud compute http-health-checks create basic-check
gcloud compute target-pools create www-pool \
  --region="$REGION" \
  --http-health-check=basic-check

# 3. Attach web1, web2, web3 to the target pool
gcloud compute target-pools add-instances www-pool \
  --zone="$ZONE" \
  --instances=web1,web2,web3

# 4. Create regional forwarding rule on port 80
gcloud compute forwarding-rules create www-rule \
  --region="$REGION" \
  --ports=80 \
  --address=network-lb-ip-1 \
  --target-pool=www-pool
```

*Console Verification:* Confirmed `network-lb-ip-1` (`136.107.56.128`) reserved in `us-east4`, and `www-pool` showing all 3 instances (`web1`, `web2`, `web3`) healthy (green checkmarks) under **Network Services → Load balancing**.

---

### Task 3: Create the Global HTTP Application Load Balancer (L7)

```bash
# 1. Create startup script that queries GCP Metadata Server for the VM hostname
cat <<'EOF' > /tmp/startup-lb.sh
#!/bin/bash
apt-get update
apt-get install -y apache2
a2ensite default-ssl
a2enmod ssl
vm_hostname="$(curl -H "Metadata-Flavor:Google" http://169.254.169.254/computeMetadata/v1/instance/name)"
echo "Page served from: $vm_hostname" > /var/www/html/index.html
systemctl restart apache2
EOF

# 2. Create Instance Template & Managed Instance Group (MIG)
gcloud compute instance-templates create lb-backend-template \
  --region="$REGION" \
  --network=default \
  --subnet=default \
  --tags=allow-health-check \
  --machine-type=e2-medium \
  --image-family="$IMAGE_FAMILY" \
  --image-project=debian-cloud \
  --metadata-from-file=startup-script=/tmp/startup-lb.sh

gcloud compute instance-groups managed create lb-backend-group \
  --template=lb-backend-template \
  --size=2 \
  --zone="$ZONE"

# 3. Allow Google Cloud health-check probe IP ranges to reach port 80
gcloud compute firewall-rules create fw-allow-health-check \
  --network=default \
  --action=allow \
  --direction=ingress \
  --source-ranges=130.211.0.0/22,35.191.0.0/16 \
  --target-tags=allow-health-check \
  --rules=tcp:80

# 4. Reserve global static IP, health check, backend service, URL map, proxy, and forwarding rule
gcloud compute addresses create lb-ipv4-1 --ip-version=IPV4 --global
gcloud compute health-checks create http http-basic-check --port=80

gcloud compute backend-services create web-backend-service \
  --protocol=HTTP \
  --port-name=http \
  --health-checks=http-basic-check \
  --global

gcloud compute backend-services add-backend web-backend-service \
  --instance-group=lb-backend-group \
  --instance-group-zone="$ZONE" \
  --global

gcloud compute url-maps create web-map-http \
  --default-service=web-backend-service

gcloud compute target-http-proxies create http-lb-proxy \
  --url-map=web-map-http

gcloud compute forwarding-rules create http-content-rule \
  --address=lb-ipv4-1 \
  --global \
  --target-http-proxy=http-lb-proxy \
  --ports=80
```

*Browser Verification:* Navigating to `http://34.149.84.178` (`lb-ipv4-1`) returned **`Page served from: lb-backend-group-8jcz`**, confirming healthy end-to-end routing through the global HTTP Load Balancer to the Managed Instance Group!

---

## Troubleshooting Notes & Lessons Learned

- **Bash History Expansion Trap (`!/bin/bash: event not found`):** Passing `#!/bin/bash` inside double quotes (`--metadata=startup-script="#!/bin/bash..."`) in an interactive Cloud Shell session triggered Bash `!` history expansion and split the command! **Fix:** Always run `set +H` and use `--metadata-from-file=startup-script=/tmp/startup.sh` with a heredoc (`cat <<'EOF'`)—cleaner, safer, and zero quoting bugs.
- **Clean Recovery After Partial VM Creation:** When an earlier command left `web1` created without its startup script, I cleanly deleted `web1 web2 web3` (`gcloud compute instances delete ... --quiet`) and recreated them from scratch with the file-based startup scripts.
- **Google Health Check IP Ranges (`130.211.0.0/22`, `35.191.0.0/16`):** Without `fw-allow-health-check` allowing Google's centralized probe IPs onto `tcp:80` for tag `allow-health-check`, the HTTP Load Balancer marks every MIG backend unhealthy and returns `502`!
- **Global Propagation Time:** Global HTTP Load Balancers typically take 3–5 minutes for the global forwarding rule and backend health checks to turn green.

---

## Key Proof Screenshots (Full 18-Image Set in [`./screenshots/`](./screenshots/README.md))

### Task 1 — `web1`, `web2`, `web3` Running in `us-east4-c`
![web1, web2, and web3 Running in us-east4-c](./screenshots/04-task1-web1-web2-web3-running.png)

### Task 2 — Network Load Balancer (`www-pool`) Healthy Across All 3 VMs
![Network Load Balancer www-pool Healthy Backends](./screenshots/08-task2-www-pool-details-healthy-backends.png)

### Task 3 — Firewall Rules (`fw-allow-health-check` & `www-firewall-network-lb`)
![Firewall Rules for Load Balancer and Health Checks](./screenshots/14-task3-firewall-rules-lb-and-health-check.png)

### Task 3 — Both Load Balancers Active & Healthy (`web-map-http` & `www-pool`)
![Both Load Balancers Active and Healthy](./screenshots/16-task3-both-load-balancers-healthy.png)

### Task 3 — Global HTTP Load Balancer (`web-map-http`) Details
![Global HTTP Load Balancer web-map-http Details](./screenshots/17-task3-http-lb-web-map-http-details.png)

### Live Browser Verification — Served by Managed Instance Group VM
![Live Browser Test Page Served From lb-backend-group-8jcz](./screenshots/18-task3-browser-test-page-served-from-mig.png)

👉 **[Browse all 18 step-by-step screenshots](./screenshots/README.md)**
