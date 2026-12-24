FROM jenkins/jenkins:lts-jdk21
USER root
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl gnupg git unzip && rm -rf /var/lib/apt/lists/*
USER jenkins
# Controller only. Run builds and Terraform on dedicated agents, not the controller.
