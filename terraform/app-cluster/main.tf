resource "google_container_cluster" "app" {
  name                     = var.cluster_name
  location                 = var.region
  network                  = "default"
  subnetwork               = "default"
  remove_default_node_pool = true
  initial_node_count       = 1
  deletion_protection      = true
  networking_mode          = "VPC_NATIVE"
  ip_allocation_policy {}
  release_channel { channel = "REGULAR" }
  workload_identity_config { workload_pool = "${var.project_id}.svc.id.goog" }
  network_policy { enabled = true; provider = "CALICO" }
}
resource "google_container_node_pool" "app" {
  name       = "app-pool"
  cluster    = google_container_cluster.app.name
  location   = var.region
  node_count = 1
  autoscaling { min_node_count = 1; max_node_count = 3 }
  node_config {
    machine_type    = "e2-standard-2"
    service_account = var.node_service_account
    oauth_scopes    = ["https://<scrubbed-url-domain>/auth/cloud-platform"]
    metadata = { disable-legacy-endpoints = "true" }
    workload_metadata_config { mode = "GKE_METADATA" }
  }
}
