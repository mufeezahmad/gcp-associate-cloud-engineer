#!/usr/bin/env bash
# ==============================================================================
# GSP322 - Build a Secure Google Cloud Network: Hardening Script
# Demonstrates least-privilege VPC firewall rules, VM network tags, and
# zero-trust IAP -> Bastion -> App Server SSH architecture on GCP.
# ==============================================================================

set -euo pipefail

# --- Configuration (replace tag suffixes if running in a new lab session) ---
VPC_NAME="acme-vpc"
ZONE="us-east4-c"
MGMT_SUBNET="acme-mgmt-subnet"
IAP_RANGE="35.235.240.0/20"

SSH_IAP_TAG="${SSH_IAP_TAG:-grant-ssh-iap-ingress-ql-178}"
HTTP_TAG="${HTTP_TAG:-grant-http-ingress-ql-178}"
SSH_INTERNAL_TAG="${SSH_INTERNAL_TAG:-grant-ssh-internal-ingress-ql-178}"

echo "==> 1. Discovering management subnet CIDR for ${MGMT_SUBNET}..."
MGMT_CIDR=$(gcloud compute networks subnets list \
  --filter="name=${MGMT_SUBNET}" \
  --format="value(ipCidrRange)")
echo "    Found CIDR: ${MGMT_CIDR}"

echo "==> 2. Deleting overly permissive 'open-access' firewall rule..."
gcloud compute firewall-rules delete open-access --quiet || true

echo "==> 3. Starting private bastion VM in ${ZONE}..."
gcloud compute instances start bastion --zone="${ZONE}"

echo "==> 4. Creating IAP-only SSH ingress rule and tagging bastion..."
gcloud compute firewall-rules create "${SSH_IAP_TAG}" \
  --network="${VPC_NAME}" \
  --direction=INGRESS \
  --action=ALLOW \
  --rules=tcp:22 \
  --source-ranges="${IAP_RANGE}" \
  --target-tags="${SSH_IAP_TAG}"

gcloud compute instances add-tags bastion \
  --zone="${ZONE}" \
  --tags="${SSH_IAP_TAG}"

echo "==> 5. Creating public HTTP ingress rule and tagging juice-shop..."
gcloud compute firewall-rules create "${HTTP_TAG}" \
  --network="${VPC_NAME}" \
  --direction=INGRESS \
  --action=ALLOW \
  --rules=tcp:80 \
  --source-ranges="0.0.0.0/0" \
  --target-tags="${HTTP_TAG}"

gcloud compute instances add-tags juice-shop \
  --zone="${ZONE}" \
  --tags="${HTTP_TAG}"

echo "==> 6. Creating internal SSH ingress rule (${MGMT_CIDR}) and tagging juice-shop..."
gcloud compute firewall-rules create "${SSH_INTERNAL_TAG}" \
  --network="${VPC_NAME}" \
  --direction=INGRESS \
  --action=ALLOW \
  --rules=tcp:22 \
  --source-ranges="${MGMT_CIDR}" \
  --target-tags="${SSH_INTERNAL_TAG}"

gcloud compute instances add-tags juice-shop \
  --zone="${ZONE}" \
  --tags="${SSH_INTERNAL_TAG}"

echo "==> 7. Auditing active firewall rules on ${VPC_NAME}..."
gcloud compute firewall-rules list --filter="network:${VPC_NAME}"

echo ""
echo "Done! Next, verify the two-hop SSH connection:"
echo "  1) gcloud compute ssh bastion --zone=${ZONE} --tunnel-through-iap"
echo "  2) (Inside bastion) gcloud compute ssh juice-shop --zone=${ZONE} --internal-ip"
