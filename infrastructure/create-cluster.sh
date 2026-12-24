#!/usr/bin/env bash
set -euo pipefail
PROJECT=${PROJECT:-algebraic-fin-458321-f0}
CLUSTER=${CLUSTER:-jenkins-cicd}
ZONE=${ZONE:-asia-south1-a}
gcloud config set project "$PROJECT"
if ! gcloud container clusters describe "$CLUSTER" --zone "$ZONE" --project "$PROJECT" >/dev/null 2>&1; then
  gcloud container clusters create "$CLUSTER" --zone "$ZONE" --project "$PROJECT" --num-nodes 2 --machine-type e2-standard-4 --enable-ip-alias --enable-autoscaling --min-nodes 2 --max-nodes 4
fi
gcloud container clusters get-credentials "$CLUSTER" --zone "$ZONE" --project "$PROJECT"
kubectl apply -f kubernetes/namespace.yaml
kubectl apply -f kubernetes/jenkins-rbac.yaml
kubectl apply -f kubernetes/agent-rbac.yaml
kubectl apply -f kubernetes/jenkins-pvc.yaml
kubectl apply -f kubernetes/jenkins-service.yaml
kubectl apply -f kubernetes/jenkins-statefulset.yaml
kubectl rollout status statefulset/jenkins -n jenkins --timeout=600s
