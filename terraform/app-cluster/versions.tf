terraform {
  required_version = ">= 1.6.0"
  required_providers {
    google = { source = "hashicorp/google", version = "~> 6.0" }
  }
  # Configure a remote GCS backend before shared or production use.
}
provider "google" { project = var.project_id; region = var.region }
