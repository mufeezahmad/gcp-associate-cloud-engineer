#!/usr/bin/env bash
# ==============================================================================
# GSP321 - Develop Your Google Cloud Network: Challenge Lab
# Automates:
#   Tasks 1-2: Custom griffin-dev-vpc & griffin-prod-vpc with 2 subnets each
#   Task 3:    Dual-NIC bastion host (griffin-bastion) bridging both mgmt subnets
#   Task 4:    Cloud SQL MySQL 8.0 (griffin-dev-db) + wordpress DB & wp_user
#   Task 5:    2-node GKE cluster (griffin-dev, e2-standard-4) in griffin-dev-wp
#   Tasks 6-7: K8s secrets, PVC, Cloud SQL Proxy key, WordPress deployment & LB
#   Task 9:    Grant roles/monitoring.editor (--condition=None) to second engineer
# ==============================================================================

set -euo pipefail

PROJECT_ID="${PROJECT_ID:-$(gcloud config get-value project)}"
REGION="${REGION:-us-central1}"
ZONE="${ZONE:-us-central1-f}"
SECOND_USER="${SECOND_USER:-student-01-35a270ca74fe@qwiklabs.net}"
DB_PASSWORD="${DB_PASSWORD:-stormwind_rules}"

echo "==> Enabling required APIs..."
gcloud services enable \
  compute.googleapis.com \
  sqladmin.googleapis.com \
  container.googleapis.com \
  monitoring.googleapis.com

echo "==> Tasks 1 & 2: Creating griffin-dev-vpc and griffin-prod-vpc..."
gcloud compute networks create griffin-dev-vpc --subnet-mode=custom
gcloud compute networks subnets create griffin-dev-wp \
  --network=griffin-dev-vpc --region="${REGION}" --range=192.168.16.0/20
gcloud compute networks subnets create griffin-dev-mgmt \
  --network=griffin-dev-vpc --region="${REGION}" --range=192.168.32.0/20

gcloud compute networks create griffin-prod-vpc --subnet-mode=custom
gcloud compute networks subnets create griffin-prod-wp \
  --network=griffin-prod-vpc --region="${REGION}" --range=192.168.48.0/20
gcloud compute networks subnets create griffin-prod-mgmt \
  --network=griffin-prod-vpc --region="${REGION}" --range=192.168.64.0/20

gcloud compute firewall-rules create griffin-dev-allow-ssh \
  --network=griffin-dev-vpc --allow=tcp:22 --source-ranges=35.235.240.0/20
gcloud compute firewall-rules create griffin-prod-allow-ssh \
  --network=griffin-prod-vpc --allow=tcp:22 --source-ranges=35.235.240.0/20

echo "==> Task 3: Creating multi-NIC bastion host (griffin-bastion)..."
gcloud compute instances create griffin-bastion \
  --zone="${ZONE}" \
  --machine-type=e2-medium \
  --network-interface=subnet=griffin-dev-mgmt,no-address \
  --network-interface=subnet=griffin-prod-mgmt

echo "==> Task 4: Creating Cloud SQL instance (griffin-dev-db) & initializing WordPress DB..."
gcloud sql instances create griffin-dev-db \
  --database-version=MYSQL_8_0 \
  --tier=db-n1-standard-1 \
  --region="${REGION}" \
  --root-password="${DB_PASSWORD}"

DB_CONN_NAME="$(gcloud sql instances describe griffin-dev-db --format='value(connectionName)')"
echo "    DB_CONN_NAME=${DB_CONN_NAME}"

cloud-sql-proxy "${DB_CONN_NAME}" --port 3307 &
PROXY_PID=$!
sleep 3

MYSQL_PWD="${DB_PASSWORD}" mysql -h 127.0.0.1 -P 3307 -u root <<EOF
CREATE DATABASE IF NOT EXISTS wordpress;
CREATE USER IF NOT EXISTS "wp_user"@"%" IDENTIFIED BY "${DB_PASSWORD}";
GRANT ALL PRIVILEGES ON wordpress.* TO "wp_user"@"%";
FLUSH PRIVILEGES;
EOF

kill "${PROXY_PID}" 2>/dev/null || true

echo "==> Task 5: Creating GKE cluster (griffin-dev)..."
gcloud container clusters create griffin-dev \
  --zone="${ZONE}" \
  --network=griffin-dev-vpc \
  --subnetwork=griffin-dev-wp \
  --machine-type=e2-standard-4 \
  --num-nodes=2

echo "==> Tasks 6 & 7: Configuring Kubernetes secrets, PVC, and WordPress deployment..."
gcloud container clusters get-credentials griffin-dev --zone="${ZONE}" --project="${PROJECT_ID}"

mkdir -p "${HOME}/wp-k8s" && cd "${HOME}/wp-k8s"
gsutil -m cp -r gs://spls/gsp321/wp-k8s/* .

sed -i "s/username_goes_here/wp_user/g; s/password_goes_here/${DB_PASSWORD}/g; s/change_me/${DB_PASSWORD}/g" wp-env.yaml
kubectl apply -f wp-env.yaml

gcloud iam service-accounts keys create key.json \
  --iam-account="cloud-sql-proxy@${PROJECT_ID}.iam.gserviceaccount.com"
kubectl create secret generic cloudsql-instance-credentials --from-file=key.json

sed -i "s|YOUR_SQL_INSTANCE|${DB_CONN_NAME}|g" wp-deployment.yaml
kubectl apply -f wp-deployment.yaml
kubectl apply -f wp-service.yaml

echo "==> Task 9: Granting roles/monitoring.editor to ${SECOND_USER}..."
gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
  --member="user:${SECOND_USER}" \
  --role="roles/monitoring.editor" \
  --condition=None

echo ""
echo "==> Done! Check your WordPress LoadBalancer EXTERNAL-IP with:"
echo "    kubectl get svc wordpress"
echo "    Then create an HTTP Uptime Check (Task 8) in Cloud Monitoring targeting http://<EXTERNAL-IP>/"
