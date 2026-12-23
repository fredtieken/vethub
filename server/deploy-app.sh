#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$script_dir"

if ! kubectl get secret postgres-credentials >/dev/null 2>&1; then
  echo "PostgreSQL credentials are missing. Run ./deploy-postgres.sh first." >&2
  exit 1
fi

docker build -t vethub-server:latest .
minikube image load vethub-server:latest
kubectl apply -f "$script_dir/vethub-server.yaml"
kubectl rollout status deployment/vethub-server

echo "App deployed. Get its Minikube URL with: minikube service vethub-server --url"
