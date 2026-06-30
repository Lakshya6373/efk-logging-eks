#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../terraform"

echo "[deploy] Initializing Terraform..."
terraform init

echo "[deploy] Deploying EFK stack..."
terraform apply -auto-approve

echo "[deploy] Waiting for Elasticsearch..."
kubectl wait --for=condition=Ready pods -l app=elasticsearch-master -n logging --timeout=300s

echo "[deploy] Waiting for Kibana..."
kubectl wait --for=condition=Ready pods -l app=kibana -n logging --timeout=120s

echo ""
echo "EFK stack deployed."
echo "  Kibana: kubectl port-forward svc/kibana-kibana 5601:5601 -n logging"
echo "  Open:   http://localhost:5601"
echo "  Create index pattern: fluent-bit-* (Discover > Index Patterns)"
