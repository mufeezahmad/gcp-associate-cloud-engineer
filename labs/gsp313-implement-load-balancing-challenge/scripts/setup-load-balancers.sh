#!/usr/bin/env bash
# ==============================================================================
# GSP313 - Implement Load Balancing on Compute Engine: Automation Script
# Builds:
#   Task 1: 3 Apache VMs (web1..web3) + www-firewall-network-lb
#   Task 2: Regional Passthrough Network Load Balancer (www-pool, network-lb-ip-1)
#   Task 3: Global External HTTP Application Load Balancer (MIG + web-map-http)
# ==============================================================================

set -euo pipefail
set +H  # Prevent Bash history expansion on '!' inside startup scripts

REGION="${REGION:-us-east4}"
ZONE="${ZONE:-us-east4-c}"
IMAGE_FAMILY="${IMAGE_FAMILY:-debian-12}"

echo "==> Task 1: Creating web1, web2, web3 with Apache startup scripts..."
for i in 1 2 3; do
  cat <<EOF > "/tmp/startup-web${i}.sh"
#!/bin/bash
apt-get update
apt-get install -y apache2
systemctl restart apache2
echo "<h3>Web Server: web${i}</h3>" > /var/www/html/index.html
EOF

  gcloud compute instances create "web${i}" \
    --zone="${ZONE}" \
    --machine-type=e2-small \
    --tags=network-lb-tag \
    --image-family="${IMAGE_FAMILY}" \
    --image-project=debian-cloud \
    --metadata-from-file="startup-script=/tmp/startup-web${i}.sh"
done

gcloud compute firewall-rules create www-firewall-network-lb \
  --target-tags=network-lb-tag \
  --allow=tcp:80

echo "==> Task 2: Configuring Regional Network Load Balancer (www-pool)..."
gcloud compute addresses create network-lb-ip-1 --region="${REGION}"
gcloud compute http-health-checks create basic-check

gcloud compute target-pools create www-pool \
  --region="${REGION}" \
  --http-health-check=basic-check

gcloud compute target-pools add-instances www-pool \
  --zone="${ZONE}" \
  --instances=web1,web2,web3

gcloud compute forwarding-rules create www-rule \
  --region="${REGION}" \
  --ports=80 \
  --address=network-lb-ip-1 \
  --target-pool=www-pool

echo "==> Task 3: Configuring Global HTTP Application Load Balancer (web-map-http)..."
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

gcloud compute instance-templates create lb-backend-template \
  --region="${REGION}" \
  --network=default \
  --subnet=default \
  --tags=allow-health-check \
  --machine-type=e2-medium \
  --image-family="${IMAGE_FAMILY}" \
  --image-project=debian-cloud \
  --metadata-from-file=startup-script=/tmp/startup-lb.sh

gcloud compute instance-groups managed create lb-backend-group \
  --template=lb-backend-template \
  --size=2 \
  --zone="${ZONE}"

gcloud compute firewall-rules create fw-allow-health-check \
  --network=default \
  --action=allow \
  --direction=ingress \
  --source-ranges=130.211.0.0/22,35.191.0.0/16 \
  --target-tags=allow-health-check \
  --rules=tcp:80

gcloud compute addresses create lb-ipv4-1 --ip-version=IPV4 --global
gcloud compute health-checks create http http-basic-check --port=80

gcloud compute backend-services create web-backend-service \
  --protocol=HTTP \
  --port-name=http \
  --health-checks=http-basic-check \
  --global

gcloud compute backend-services add-backend web-backend-service \
  --instance-group=lb-backend-group \
  --instance-group-zone="${ZONE}" \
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

echo ""
echo "Done! Load balancer IPs:"
echo -n "  Network LB (network-lb-ip-1): "
gcloud compute addresses describe network-lb-ip-1 --region="${REGION}" --format="value(address)"
echo -n "  HTTP LB    (lb-ipv4-1):       "
gcloud compute addresses describe lb-ipv4-1 --global --format="value(address)"
