terraform {
  required_version = ">= 1.6"
  required_providers {
    google = { source = "hashicorp/google", version = "~> 6.0" }
  }
  # Add a GCS backend before any shared apply.
}
variable "project_id" { type = string }
variable "region" { type = string; default = "asia-south1" }
variable "node_service_account" { type = string }
provider "google" { project = var.project_id; region = var.region }
resource "google_container_cluster" "main" {
  name = "jenkins-app"
  location = var.region
  network = "default"
  subnetwork = "default"
  remove_default_node_pool = true
  initial_node_count = 1
  deletion_protection = true
  networking_mode = "VPC_NATIVE"
  ip_allocation_policy {}
  workload_identity_config { workload_pool = "${var.project_id}.svc.id.goog" }
  release_channel { channel = "REGULAR" }
}
resource "google_container_node_pool" "workers" {
  name = "workers"
  cluster = google_container_cluster.main.name
  location = var.region
  node_count = 1
  autoscaling { min_node_count = 1; max_node_count = 3 }
  node_config {
    machine_type = "e2-standard-2"
    service_account = var.node_service_account
    oauth_scopes = ["https://<scrubbed-url-domain>/auth/cloud-platform"]
    workload_metadata_config { mode = "GKE_METADATA" }
  }
}
