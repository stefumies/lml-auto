terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "4.84.0"
    }
  }

  backend "gcs" {
    bucket = "shopify-app-prod-terraform-state"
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
  type = string
  description = "The fully qualified domain name (FQDN) where the app will be accessed when it's deployed. Must include HTTPS."
}

module "project_infra_shared" {
  source             = "../../shared/shopify"
  project            = var.gc_project
  region             = var.gc_region
  git_sha            = var.git_sha
  access_token       = var.access_token
  app_access_token   = var.app_access_token
  shopify_api_key    = var.shopify_api_key
  shopify_api_secret = var.shopify_api_secret
  shopify_scopes     = var.shopify_scopes
  shopify_app_host   = var.shopify_app_host
  billing_cron_shops = "offline_lumoral-fi.myshopify.com,offline_lumoral-se.myshopify.com"
  environment        = "production"
}

