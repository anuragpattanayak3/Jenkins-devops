# Terraform GKE runtime deployment starter

This is a **lab starter**, not a completed production rollout. Jenkins runs on a GCE Ubuntu VM. `jenkins-controller/Dockerfile` packages Jenkins; `jenkins-controller/compose.yaml` binds the UI to localhost for SSH-tunnel access. `Dockerfile` builds a separate Nginx demo website.

## Prerequisites
- GCP project with billing, Compute Engine and Kubernetes APIs enabled.
- GCE Ubuntu VM, Docker Engine and Compose plugin installed; run `docker compose -f jenkins-controller/compose.yaml up -d --build` from the repository root. SSH-tunnel to port 8080; retrieve unlock password using `docker compose -f jenkins-controller/compose.yaml exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword`.
- Dedicated GCE service account with narrowly scoped GKE and node-service-account permissions, attached to the VM; do not use downloaded JSON keys.
- Dedicated **non-controller** Jenkins agent labeled `gcp-provisioner` with `terraform`, `gcloud`, `gke-gcloud-auth-plugin`, `kubectl`, and network access to GKE API. Set up agent connectivity and permissions before running the deployment job.
- Configure a GCS Terraform backend and import any existing resources before first apply. Local state in an ephemeral Jenkins workspace is unsafe and can cause duplicate infrastructure. Restrict apply permissions and require approval for production.
- Create a dedicated GKE node service account with the required node logging/monitoring permissions.
- Set `PROJECT_ID` and `NODE_SERVICE_ACCOUNT` in `Jenkinsfile.deploy`. Update networking and node pool sizing for your environment.

## Pipeline
1. Build and push `Dockerfile` to Docker Hub with a unique immutable tag using the existing image-build job after its agent/build setup is verified.
2. Create a Jenkins Pipeline job named `deploy-application`, SCM branch `devops-automation`, script path `Jenkinsfile.deploy`.
3. Invoke it with `IMAGE_REF=docker.io/<dockerhub-user>/<repo>:<tag>`.
4. It validates Terraform, reconciles a GKE cluster, gets credentials, applies namespace/Deployment/Service/HPA, sets the image, and waits for rollout.
5. For public access, reserve a global address named `jenkins-app-ip`, change `app.example.com` in `kubernetes/runtime/certificate.yaml`, create DNS A record, then apply certificate and ingress **after** domain, load-balancer, and health-check configuration are reviewed. Enable HTTPS-only behavior with a suitable FrontendConfig or Gateway configuration.

## Security and caveats
- Current Terraform uses the **default VPC** and public control plane for simplicity. Production needs a dedicated VPC, private nodes, authorized API access, firewall policy, Cloud NAT, remote state, quotas, policy checks, IAM separation, audit logs, and backups.
- Kubernetes manifests have no default-deny policy yet: design explicit ingress/egress allowances for load balancer health checks and DNS before enforcing it.
- Image tags should be immutable; prefer digest-pinned deployment. Avoid rebuilding on the controller.
- The Jenkins Kubernetes plugin can launch ephemeral agents in a **separate, pre-existing GKE agent cluster**; it cannot provision GKE itself. The `gcp-provisioner` label here deliberately assumes a separately configured agent so Terraform can run safely.
- `Jenkinsfile.image-build` remains an experimental rootless BuildKit job; test and correct its agent/runtime setup and trigger wiring before using it as a parent job. It is **not yet** wired automatically to `deploy-application`.
- Terraform `deletion_protection = true` prevents accidental deletion; review any deliberate teardown separately.
- Visual in this file was generated with Microsoft Copilot (architecture illustration provided in the accompanying chat).
