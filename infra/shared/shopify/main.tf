variable "project" {
  type        = string
  description = "The project ID"
}

variable "region" {
  type        = string
  description = "The region to deploy to"
}

variable "git_sha" {
  type        = string
  description = "The git SHA to use for the image tag"
}

variable "access_token" {
  type        = string
  description = "Google Cloud access token"
}

variable "app_access_token" {
  type        = string
  description = "App access token"
}

variable "shopify_api_key" {
  type        = string
  description = "Shopify api key"
}

variable "shopify_api_secret" {
  type        = string
  description = "Shopify api secret"
}

variable "shopify_scopes" {
  type        = string
  description = "Shopify scopes"
}

variable "shopify_app_host" {
  type        = string
  description = "The fully qualified domain name (FQDN) where the app will be accessed when it's deployed. Must include HTTPS."
}

variable "billing_cron_shops" {
  type        = string
  description = "Comma-separated shop session ids to process in the billing sweep"
}

variable "environment" {
  type        = string
  description = "environment"
}

locals {
  is_prod = var.environment == "production"
}

provider "google" {
  project      = var.project
  region       = var.region
  access_token = var.access_token
}

# Enable the required APIs
resource "google_project_service" "artifactregistry_api" {
  service = "artifactregistry.googleapis.com"
}

resource "google_project_service" "run_api" {
  service = "run.googleapis.com"
}

resource "google_project_service" "vpcaccess-api" {
  service = "vpcaccess.googleapis.com"
}

resource "google_project_service" "redis_api" {
  service = "redis.googleapis.com"
}

resource "google_project_service" "cloudscheduler_api" {
  service = "cloudscheduler.googleapis.com"
}

# Create VPC
resource "google_compute_network" "shopify_redis_vpc" {
  project                 = var.project
  name                    = "shopify-redis-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "shopify_redis_subnet" {
  name          = "shopify-redis-subnet"
  network       = google_compute_network.shopify_redis_vpc.self_link
  ip_cidr_range = "10.8.0.0/28"
  region        = var.region
  depends_on    = [google_compute_network.shopify_redis_vpc]
}

resource "google_vpc_access_connector" "shopify_redis_vpc_connector" {
  name = "redis-connector"
  subnet {
    name = google_compute_subnetwork.shopify_redis_subnet.name
  }

  depends_on = [google_compute_network.shopify_redis_vpc, google_compute_subnetwork.shopify_redis_subnet, google_project_service.vpcaccess-api]
}

# Redis

resource "google_redis_instance" "shopify_redis_instance" {
  name               = "shopify-redis"
  tier               = "BASIC"
  memory_size_gb     = 1
  region             = var.region
  redis_version      = "REDIS_6_X"
  authorized_network = google_compute_network.shopify_redis_vpc.id

  lifecycle {
    prevent_destroy = true
  }
}

# Cloud Run service
resource "google_cloud_run_v2_service" "shopify" {
  name     = "shopify-app"
  location = var.region
  ingress  = "INGRESS_TRAFFIC_ALL"

  template {
    vpc_access {
      connector = google_vpc_access_connector.shopify_redis_vpc_connector.id
      egress    = "PRIVATE_RANGES_ONLY"
    }

    scaling {
      max_instance_count = local.is_prod ? 5 : 1
      min_instance_count = local.is_prod ? 1 : 0
    }

    containers {
      image = "${var.region}-docker.pkg.dev/${var.project}/docker-repo/shopify:${var.git_sha}"

      resources {
        limits = {
          cpu    = "2"
          memory = "1024Mi"
        }
      }

      env {
        name  = "ACCESS_TOKEN"
        value = var.app_access_token
      }

      env {
        name  = "REDIS"
        value = "redis://${google_redis_instance.shopify_redis_instance.host}:${google_redis_instance.shopify_redis_instance.port}"
      }

      env {
        name  = "SHOPIFY_API_KEY"
        value = var.shopify_api_key
      }

      env {
        name  = "SHOPIFY_API_SECRET"
        value = var.shopify_api_secret
      }

      env {
        name  = "SCOPES"
        value = var.shopify_scopes
      }

      env {
        name  = "HOST"
        value = var.shopify_app_host
      }

      env {
        name  = "APP_ENV"
        value = var.environment
      }

      env {
        name  = "BILLING_CRON_SHOPS"
        value = var.billing_cron_shops
      }

      env {
        name  = "NODE_OPTIONS"
        value = "--dns-result-order=ipv4first"
      }
    }
  }

  traffic {
    type    = "TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST"
    percent = 100
  }

  depends_on = [
    google_project_service.run_api,
    google_project_service.artifactregistry_api,
    google_project_service.redis_api,
    google_redis_instance.shopify_redis_instance,
    google_compute_network.shopify_redis_vpc,
    google_compute_subnetwork.shopify_redis_subnet,
    google_vpc_access_connector.shopify_redis_vpc_connector
  ]
}

data "google_iam_policy" "noauth" {
  binding {
    role = "roles/run.invoker"
    members = [
      "allUsers",
    ]
  }
}

resource "google_cloud_run_service_iam_policy" "noauth" {
  location = google_cloud_run_v2_service.shopify.location
  project  = google_cloud_run_v2_service.shopify.project
  service  = google_cloud_run_v2_service.shopify.name

  policy_data = data.google_iam_policy.noauth.policy_data

  depends_on = [google_cloud_run_v2_service.shopify]
}

resource "google_cloud_scheduler_job" "shopify_billing_cron" {
  name             = "shopify-billing-cron"
  description      = "Trigger the Shopify billing sweep every day at 08:00."
  schedule         = "0 8 * * *"
  time_zone        = "Europe/Helsinki"
  attempt_deadline = "1800s"
  region           = var.region

  http_target {
    http_method = "POST"
    uri         = "${google_cloud_run_v2_service.shopify.uri}/app/billing/run-cron"

    headers = {
      "x-shopify-access-token" = var.app_access_token
    }
  }

  depends_on = [
    google_project_service.cloudscheduler_api,
    google_cloud_run_v2_service.shopify,
    google_cloud_run_service_iam_policy.noauth,
  ]
}



