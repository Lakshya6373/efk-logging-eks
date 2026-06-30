#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../terraform"

echo "[destroy] Destroying Terraform resources..."
terraform destroy -auto-approve

echo "[destroy] Cleaning up PVCs..."
kubectl delete pvc -l app=elasticsearch-master -n logging --ignore-not-found

echo "[destroy] EFK stack removed."
