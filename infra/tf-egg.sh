if [ -z "$GC_PROJECT" ]; then
    echo "GC_PROJECT not set"
    exit 1
fi

if [ -z "$GC_REGION" ]; then
    echo "GC_REGION not set"
    exit 1
fi

# Set default project
gcloud config set project $GC_PROJECT

# Rename this accordingly
GITHUB_REPO=koite-health/lumoral-app_2
GC_PROJECT_NUMBER=$(gcloud projects describe ${GC_PROJECT} --format="value(projectNumber)")
GC_POOL_ID="projects/${GC_PROJECT_NUMBER}/locations/global/workloadIdentityPools/default-identity-pool"

# Create service account
gcloud iam service-accounts create lumoral-service-account --display-name="Lumoral service account"

# Grant permissions
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
  --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
  --role=roles/cloudfunctions.serviceAgent

gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/secretmanager.admin

# Allow serviceusage.services.list
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/serviceusage.serviceUsageConsumer

# Allow SQL client role
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/cloudsql.admin

# Allow cloud run role
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/run.admin

#Allow network role
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/compute.networkAdmin

# Allow vpc role
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/vpcaccess.admin

# Allow cloud functions role
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/cloudfunctions.developer

# Allow cloud scheduler
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/cloudscheduler.admin

# Allow artifact
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/artifactregistry.admin

# Allow redis
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com \
    --role=roles/redis.admin

# Enable the IAM Credentials API
gcloud services enable iamcredentials.googleapis.com

# Enable Cloud Resource Manager API
gcloud services enable cloudresourcemanager.googleapis.com

# Service Usage API
gcloud services enable serviceusage.googleapis.com

# Redis API
gcloud services enable redis.googleapis.com

# Networking API
gcloud services enable servicenetworking.googleapis.com

# VPC Access API
gcloud services enable vpcaccess.googleapis.com

# Create a Workload Identity Pool
gcloud iam workload-identity-pools create default-identity-pool \
  --location="global" \
  --display-name="Default identity pool"

# Create a Workload Identity Provider in that pool:
gcloud iam workload-identity-pools providers create-oidc "default-identity-provider" \
  --location="global" \
  --workload-identity-pool=default-identity-pool \
  --display-name="Default identity provider" \
  --attribute-mapping="google.subject=assertion.sub,attribute.actor=assertion.actor,attribute.repository=assertion.repository" \
  --issuer-uri="https://token.actions.githubusercontent.com"

# Allow authentications from the Workload Identity Provider originating from your repository to impersonate the Service Account created above:
gcloud iam service-accounts add-iam-policy-binding "lumoral-service-account@${GC_PROJECT}.iam.gserviceaccount.com" \
  --role="roles/iam.workloadIdentityUser" \
  --member="principalSet://iam.googleapis.com/${GC_POOL_ID}/attribute.repository/${GITHUB_REPO}"

# Create artifact repository
gcloud artifacts repositories create docker-repo \
    --repository-format=docker \
    --location=$GC_REGION \
    --description="Lumoral Docker Repository" \
    --no-immutable-tags

# Allow cloud run service account to access secrets
gcloud projects add-iam-policy-binding ${GC_PROJECT_NUMBER} \
    --member=serviceAccount:${GC_PROJECT_NUMBER}-compute@developer.gserviceaccount.com \
    --role=roles/secretmanager.secretAccessor

# Create lumoral api state bucket
# Rename this accordingly
gcloud storage buckets create gs://lumoral-terraform-state

# Create shopify app state bucket
# Rename this accordingly
gcloud storage buckets create gs://shopify-app-terraform-state
