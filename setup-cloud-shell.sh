#!/bin/bash
# Jednokratno postavljanje objave bez ključa (pokrenuti u Google Cloud Shellu).
set -e
PROJECT_ID=tisgrade-cro
REPO=zagrebsnowflakes/tisgrade-cro
SA=github-deploy@$PROJECT_ID.iam.gserviceaccount.com

gcloud config set project $PROJECT_ID
gcloud services enable iamcredentials.googleapis.com sts.googleapis.com firebasehosting.googleapis.com
gcloud iam service-accounts create github-deploy --display-name="GitHub objava" || true
for R in roles/firebasehosting.admin roles/serviceusage.serviceUsageConsumer roles/firebase.viewer; do
  gcloud projects add-iam-policy-binding $PROJECT_ID --member="serviceAccount:$SA" --role=$R --condition=None >/dev/null
done
gcloud iam workload-identity-pools create github --location=global --display-name="GitHub" || true
gcloud iam workload-identity-pools providers create-oidc github-repo --location=global \
  --workload-identity-pool=github --display-name="GitHub tisgrade-cro" \
  --issuer-uri="https://token.actions.githubusercontent.com" \
  --attribute-mapping="google.subject=assertion.sub,attribute.repository=assertion.repository" \
  --attribute-condition="assertion.repository=='$REPO'" || true
PN=$(gcloud projects describe $PROJECT_ID --format='value(projectNumber)')
gcloud iam service-accounts add-iam-policy-binding $SA --role=roles/iam.workloadIdentityUser \
  --member="principalSet://iam.googleapis.com/projects/$PN/locations/global/workloadIdentityPools/github/attribute.repository/$REPO" >/dev/null
echo
echo "Upisati u GitHub (Settings > Secrets and variables > Actions > Variables):"
echo "GCP_WIF_PROVIDER    = projects/$PN/locations/global/workloadIdentityPools/github/providers/github-repo"
echo "GCP_SERVICE_ACCOUNT = $SA"
echo "FIREBASE_PROJECT_ID = $PROJECT_ID"
