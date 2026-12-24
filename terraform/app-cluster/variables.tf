variable "project_id" { type = string }
variable "region" { type = string; default = "asia-south1" }
variable "cluster_name" { type = string; default = "jenkins-app" }
variable "node_service_account" { type = string; description = "Existing dedicated GKE node service account email" }
