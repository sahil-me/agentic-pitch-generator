terraform {
  required_version = ">= 1.0.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.28.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7.0"
    }
  }
}

provider "google" {
  alias                 = "billing_override"
  billing_project       = var.project_id
  region                = var.region
  user_project_override = true
}

# Enables local.bootstrap_services only. user_project_override is deliberately
# unset so the call is billed to the caller, not to the target project.
provider "google" {
  alias  = "api_bootstrap"
  region = var.region
}
