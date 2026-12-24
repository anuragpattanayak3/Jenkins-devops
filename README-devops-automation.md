# GKE Jenkins CI/CD automation (experimental scaffold)

Branch: `devops-automation`. Existing `main` remains unchanged.

## Components
- `infrastructure/create-cluster.sh`: creates a **zonal** GKE Standard cluster named `jenkins-cicd` in `asia-south1-a` if absent, then applies Kubernetes manifests. This incurs Google Cloud charges.
- `kubernetes/`: namespaces, Jenkins StatefulSet/PVC/Service, least-scope starter RBAC, example application Deployment/Service.
- `Jenkinsfile.image-build`: parameterized Docker Hub image build using rootless BuildKit.
- `Jenkinsfile.deploy`: parameterized application rollout using `node(POD_LABEL)`.
- `jenkins/jobs.groovy`: Job DSL definitions for both pipelines.

## Bootstrap
1. Authenticate `gcloud` and `kubectl`, enable GKE API, review quotas and costs.
2. From repository root run `bash infrastructure/create-cluster.sh`.
3. Access controller via `kubectl -n jenkins port-forward svc/jenkins 8080:8080`.
4. Complete Jenkins setup; install Kubernetes, Git, Pipeline, Credentials Binding, Job DSL, and Configuration as Code plugins. Configure Kubernetes cloud **ID** `gke-jenkins`, namespace `jenkins`, and in-cluster API access. Use WebSocket agents or configure agent connectivity explicitly.
5. Add a Jenkins **Username with password** credential `dockerhub-credentials` (username = Docker Hub user, password = Docker Hub PAT).
6. Process `jenkins/jobs.groovy` with a seed job, or mount JCasC files and enable JCasC. The included `jenkins/jenkins.yaml` is a template, not automatically mounted by the StatefulSet.
7. Build a suitable application Dockerfile and run `docker-image-build` with `IMAGE_NAME` and `IMAGE_TAG`.
8. Run `deploy-application` with the same values and `DOCKERHUB_USER`.

## Important limitations before production use
- The `Dockerfile` is a toolchain demo, **not a long-running HTTP server**. The sample `app-deployment.yaml` and Service are placeholders; replace with a real server that listens on port 8080. For the existing `Hello world` Ant console program, use a Kubernetes **Job** instead of Deployment.
- Rootless BuildKit needs GKE-compatible UID mappings, security context and rootless runtime configuration; test on your selected node pool before running the image-build job.
- The image builder requires a Dockerfile in the checkout root; `checkout scm` fetches this automation repository, not a separate application repo.
- `bitnami/kubectl:latest` is an illustrative image reference; choose and pin an available maintained kubectl image before deployment.
- The deployment pipeline applies manifests and then sets the image. For repeatable deployments, template the image into manifests or use Helm/Kustomize; otherwise a later apply can revert it.
- For a private Docker Hub image, configure an `imagePullSecret` in `apps`.
- Jenkins controller and deployer RBAC must be reviewed against the plugin and workload requirements; do not grant cluster-admin.
- Use pinned images, HTTPS ingress, backups, resource quotas, NetworkPolicies, and controlled access for production.
- `infrastructure/configure-jobs.sh` is an informational placeholder, not a complete remote bootstrap.
