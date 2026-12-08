terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "4.84.0"
    }
  }

  backend "gcs" {
    bucket = "lumoral-prod-terraform-state"
    prefix = "terraform/state"
  }
}

variable "gc_project" {
  type        = string
  description = "The Google Cloud project to deploy to"
}

variable "gc_region" {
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

module "project_infra_shared" {
  source       = "../shared"
  project      = var.gc_project
  region       = var.gc_region
  git_sha      = var.git_sha
  access_token = var.access_token
  environment = "production"
}
