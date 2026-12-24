#!/usr/bin/env bash
set -euo pipefail
kubectl apply -f kubernetes/namespace.yaml
kubectl apply -f kubernetes/jenkins-rbac.yaml
kubectl apply -f kubernetes/agent-rbac.yaml
kubectl apply -f kubernetes/jenkins-pvc.yaml
kubectl apply -f kubernetes/jenkins-service.yaml
kubectl apply -f kubernetes/jenkins-statefulset.yaml
kubectl rollout status statefulset/jenkins -n jenkins --timeout=600s
printf 'Access with: kubectl -n jenkins port-forward svc/jenkins 8080:8080\n'
