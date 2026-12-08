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

resource "google_project_service" "sqladmin_api" {
  service = "sqladmin.googleapis.com"
}

resource "google_project_service" "cloudfunctions_api" {
  service = "cloudfunctions.googleapis.com"
}

resource "google_project_service" "cloudbuild_api" {
  service = "cloudbuild.googleapis.com"
}

resource "google_project_service" "cloudscheduler_api" {
  service = "cloudscheduler.googleapis.com"
}

# Cloud Run service
resource "google_cloud_run_v2_service" "backend" {
  name     = "lumoral-api"
  location = var.region
  ingress  = "INGRESS_TRAFFIC_ALL"

  template {
    scaling {
      max_instance_count = local.is_prod ? 5 : 1
      min_instance_count = local.is_prod ? 1 : 0
    }

    volumes {
      name = "cloudsql"
      cloud_sql_instance {
        instances = [google_sql_database_instance.db_instance.connection_name]
      }
    }

    containers {
      image = "${var.region}-docker.pkg.dev/${var.project}/docker-repo/main:${var.git_sha}"

      volume_mounts {
        name       = "cloudsql"
        mount_path = "/cloudsql"
      }

      env {
        name = "DATABASE_URL"
        value_source {
          secret_key_ref {
            secret  = google_secret_manager_secret.DATABASE_URL.name
            version = "latest"
          }
        }
      }
      env {
        name  = "GOOGLE_CLOUD_PROJECT"
        value = var.project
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
    google_sql_database_instance.db_instance,
    google_sql_database.db,
    google_sql_user.db_user,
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
  location = google_cloud_run_v2_service.backend.location
  project  = google_cloud_run_v2_service.backend.project
  service  = google_cloud_run_v2_service.backend.name

  policy_data = data.google_iam_policy.noauth.policy_data

  depends_on = [google_cloud_run_v2_service.backend]
}

# SQL Instance
resource "google_sql_database_instance" "db_instance" {
  name             = "lumoral"
  database_version = "POSTGRES_15"
  settings {
    tier                        = local.is_prod ? "db-g1-small" : "db-f1-micro"
    deletion_protection_enabled = local.is_prod ? true : false
    backup_configuration {
      enabled = local.is_prod ? true : false
      backup_retention_settings {
        retained_backups = 365
        retention_unit   = "COUNT"
      }
    }
  }

  depends_on = [google_project_service.sqladmin_api]
}

resource "google_sql_database" "db" {
  name       = "lumoral_db"
  instance   = google_sql_database_instance.db_instance.name
  depends_on = [google_sql_database_instance.db_instance]
}

# Create a random password
resource "random_password" "db_password" {
  length  = 32
  special = false
}

# Create DB user
resource "google_sql_user" "db_user" {
  name       = "lumoral-user"
  instance   = google_sql_database_instance.db_instance.name
  password   = random_password.db_password.result
  depends_on = [google_sql_database_instance.db_instance]
}

# Create DB secret
resource "google_secret_manager_secret" "DATABASE_URL" {
  secret_id = "DATABASE_URL"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "DATABASE_URL" {
  secret      = google_secret_manager_secret.DATABASE_URL.id
  secret_data = "postgresql://${google_sql_user.db_user.name}:${random_password.db_password.result}@localhost/${google_sql_database.db.name}?host=/cloudsql/${google_sql_database_instance.db_instance.connection_name}"

  depends_on = [
    google_sql_user.db_user,
    random_password.db_password,
    google_sql_database_instance.db_instance
  ]
}

# Cloud Functions
resource "google_storage_bucket" "schedule_bucket" {
  name     = "cloud-function-schedule-bucket-${var.environment}"
  location = var.region
}

data "archive_file" "schedule_src_zip" {
  type        = "zip"
  source_dir  = "${path.root}/../../lumoral_functions/schedule/"
  output_path = "${path.root}/../../lumoral_functions/schedule/generated/src.zip"
}


resource "google_storage_bucket_object" "schedule_src" {
  name   = "${data.archive_file.schedule_src_zip.output_md5}.zip"
  bucket = google_storage_bucket.schedule_bucket.name
  source = "${path.root}/../../lumoral_functions/schedule/generated/src.zip"
}

resource "google_cloudfunctions_function" "schedule_function" {
  name        = "schedule-check"
  description = "Customer schedule check for missed treatments that is triggered by a Cloud Schedule."
  region      = var.region

  runtime      = "nodejs22"
  entry_point  = "schedule"
  trigger_http = true

  available_memory_mb   = 256
  source_archive_bucket = google_storage_bucket.schedule_bucket.name
  source_archive_object = google_storage_bucket_object.schedule_src.name

  secret_environment_variables {
    project_id = data.google_project.project.number
    key        = "DATABASE_URL"
    secret     = google_secret_manager_secret.DATABASE_URL.secret_id
    version    = "latest"
  }

  depends_on = [
    google_project_service.cloudfunctions_api,
    google_project_service.cloudbuild_api,
    google_project_service.cloudscheduler_api,
    google_sql_database_instance.db_instance,
    google_sql_database.db,
  ]
}

resource "google_cloud_scheduler_job" "schedule_job" {
  name             = "cloud-function-schedule-scheduler"
  description      = "Trigger the ${google_cloudfunctions_function.schedule_function.name} Cloud Function every hour."
  schedule         = "0 * * * *"
  time_zone        = "Europe/Amsterdam"
  attempt_deadline = "320s"
  region           = var.region

  http_target {
    http_method = "GET"
    uri         = google_cloudfunctions_function.schedule_function.https_trigger_url

    oidc_token {
      service_account_email = "${data.google_project.project.number}-compute@developer.gserviceaccount.com"
    }
  }

  depends_on = [google_cloudfunctions_function.schedule_function]
}

data "google_project" "project" {
}

resource "google_secret_manager_secret_iam_member" "secret-access-compute" {
  secret_id = google_secret_manager_secret.DATABASE_URL.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${data.google_project.project.number}-compute@developer.gserviceaccount.com"
  depends_on = [
    google_secret_manager_secret.DATABASE_URL,
    google_secret_manager_secret_version.DATABASE_URL
  ]
}

resource "google_secret_manager_secret_iam_member" "secret-access-app" {
  secret_id = google_secret_manager_secret.DATABASE_URL.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${var.project}@appspot.gserviceaccount.com"
  depends_on = [
    google_secret_manager_secret.DATABASE_URL,
    google_secret_manager_secret_version.DATABASE_URL
  ]
}
