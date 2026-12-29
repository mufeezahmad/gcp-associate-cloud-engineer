#!/usr/bin/env bash
# ==============================================================================
# GSP342 - Implement Cloud Security Fundamentals on Google Cloud: Challenge Lab
# Automates:
#   Tasks 1-2: Verify pre-created custom IAM role & dedicated cluster SA
#   Task 3:    Bind 3 built-in observability roles + custom storage role (--condition=None)
#   Task 4:    Create zonal GKE Standard private cluster in orca-build-vpc
#              with private nodes, private endpoint, and jumphost /32 authorized network
#   Task 5:    Print commands to run inside orca-jumphost to deploy hello-server
# ==============================================================================

set -euo pipefail

PROJECT_ID="${PROJECT_ID:-$(gcloud config get-value project)}"
ZONE="${ZONE:-$(gcloud compute instances list --filter='name=orca-jumphost' --format='value(zone)')}"
JUMPHOST_IP="${JUMPHOST_IP:-$(gcloud compute instances describe orca-jumphost --zone="${ZONE}" --format='value(networkInterfaces[0].networkIP)')}"

# Override these with your lab-specific names before running
CLUSTER_NAME="${CLUSTER_NAME:-orca-cluster-352}"
SA_NAME="${SA_NAME:-orca-private-cluster-262-sa}"
CUSTOM_ROLE_ID="${CUSTOM_ROLE_ID:-orca_storage_editor_157}"

SA_EMAIL="${SA_NAME}@${PROJECT_ID}.iam.gserviceaccount.com"
CUSTOM_ROLE="projects/${PROJECT_ID}/roles/${CUSTOM_ROLE_ID}"

echo "==> Lab Configuration:"
echo "    PROJECT_ID:   ${PROJECT_ID}"
echo "    ZONE:         ${ZONE}"
echo "    JUMPHOST_IP:  ${JUMPHOST_IP}/32"
echo "    SA_EMAIL:     ${SA_EMAIL}"
echo "    CUSTOM_ROLE:  ${CUSTOM_ROLE}"
echo "    CLUSTER_NAME: ${CLUSTER_NAME}"

echo ""
echo "==> Task 1 & Task 2: Verifying custom IAM role and dedicated service account..."
gcloud iam roles describe "${CUSTOM_ROLE_ID}" --project="${PROJECT_ID}"
gcloud iam service-accounts describe "${SA_EMAIL}"

echo ""
echo "==> Task 3: Binding least-privilege IAM roles to ${SA_EMAIL}..."
for ROLE in \
  "roles/monitoring.viewer" \
  "roles/monitoring.metricWriter" \
  "roles/logging.logWriter" \
  "${CUSTOM_ROLE}"
do
  gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
    --member="serviceAccount:${SA_EMAIL}" \
    --role="${ROLE}" \
    --condition=None
done

echo ""
echo "==> Task 4: Creating private GKE Standard cluster ${CLUSTER_NAME} in ${ZONE}..."
gcloud container clusters create "${CLUSTER_NAME}" \
  --zone="${ZONE}" \
  --network="orca-build-vpc" \
  --subnetwork="orca-build-subnet" \
  --service-account="${SA_EMAIL}" \
  --num-nodes=1 \
  --disk-type=pd-standard \
  --disk-size=50 \
  --enable-ip-alias \
  --enable-private-nodes \
  --enable-private-endpoint \
  --enable-master-authorized-networks \
  --master-ipv4-cidr="172.16.0.0/28" \
  --master-authorized-networks="${JUMPHOST_IP}/32"

echo ""
echo "==> Task 4 complete! Now SSH into orca-jumphost and run Task 5:"
cat <<EOF

  gcloud compute ssh orca-jumphost --zone="${ZONE}"

  # Inside orca-jumphost (do NOT run gcloud auth login):
  sudo apt-get update && sudo apt-get install -y kubectl google-cloud-cli-gke-gcloud-auth-plugin
  echo 'export USE_GKE_GCLOUD_AUTH_PLUGIN=True' >> ~/.bashrc
  source ~/.bashrc
  gcloud container clusters get-credentials "${CLUSTER_NAME}" \\
    --internal-ip --project="${PROJECT_ID}" --zone="${ZONE}"
  kubectl create deployment hello-server --image=gcr.io/google-samples/hello-app:1.0
  kubectl expose deployment hello-server --type=LoadBalancer --port=8080
  kubectl get pods,svc
EOF
