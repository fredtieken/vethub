#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
secret_env="$(mktemp)"
trap 'rm -f "$secret_env"' EXIT
chmod 600 "$secret_env"

read -r -s -p "PostgreSQL password: " postgres_password
printf '\n' >&2
if [[ -z "$postgres_password" ]]; then
  echo "PostgreSQL password must not be empty." >&2
  exit 1
fi

{
  printf 'POSTGRES_USER=postgres\n'
  printf 'POSTGRES_PASSWORD=%s\n' "$postgres_password"
  printf 'POSTGRES_DB=vethub_db\n'
  printf 'DATASOURCE_USERNAME=postgres\n'
  printf 'DATASOURCE_PASSWORD=%s\n' "$postgres_password"
} > "$secret_env"
unset postgres_password

kubectl create secret generic postgres-credentials \
  --from-env-file="$secret_env" \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl apply -f "$script_dir/postgres.yaml"
kubectl rollout status deployment/postgres

echo "PostgreSQL is ready at jdbc:postgresql://postgres:5432/vethub_db"
