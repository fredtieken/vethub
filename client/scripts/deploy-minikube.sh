#!/usr/bin/env bash
set -euo pipefail

client_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ "$(kubectl config current-context)" != "minikube" ]]; then
  echo "The active kubectl context must be 'minikube'." >&2
  exit 1
fi

docker build \
  --build-arg VITE_SERVER_BASE_URL= \
  --tag vethub-client:latest \
  --file "$client_dir/Dockerfile" "$client_dir"
minikube image load vethub-client:latest

kubectl apply -f "$client_dir/k8s/minikube.yaml"
kubectl rollout restart deployment/vethub-client
kubectl rollout status deployment/vethub-client --timeout=180s

minikube service vethub-client --url
