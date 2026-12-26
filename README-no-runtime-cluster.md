# Persistent GKE CI/CD

This branch uses one persistent Terraform-managed GKE cluster. Jenkins runs on a GCE Ubuntu VM. `docker-image-build` builds and pushes a custom-tagged Docker Hub image and passes IMAGE_REF to `deploy-application`. The deployment job updates the existing GKE cluster, never creates one.

Infrastructure changes are managed separately through reviewed Terraform plans with GCS remote state. Jenkins Kubernetes plugin provisions ephemeral build and deployment agent pods on the existing cluster. Configure namespace-scoped RBAC, Workload Identity, ingress, HTTPS load balancing, Cloud Armor, network policies, HPA, logging and rollback before production.
