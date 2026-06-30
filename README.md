# EFK Logging Stack on EKS

Centralized logging using Elasticsearch, Fluent Bit, and Kibana on Amazon EKS. Collects logs from all pods and nodes, stores them in Elasticsearch, and visualizes via Kibana.

## What This Sets Up

- Elasticsearch (single-node for learning, production would use multi-node)
- Fluent Bit DaemonSet (lightweight log collector on every node)
- Kibana dashboard for log exploration
- Index lifecycle management (auto-delete old logs)
- Pre-configured index patterns and dashboards

## Architecture

```
+------------+     +------------+     +--------------+     +---------+
| Pod Logs   | --> | Fluent Bit | --> | Elasticsearch| --> | Kibana  |
| (stdout)   |     | (DaemonSet)|     | (StatefulSet)|     | (UI)    |
+------------+     +------------+     +--------------+     +---------+
| Node Logs  | -->
| /var/log/* |
+------------+

Fluent Bit: Collects, parses, filters logs
Elasticsearch: Indexes and stores logs
Kibana: Search, visualize, create dashboards
```

## Prerequisites

- EKS cluster running (from terraform-aws-foundation)
- kubectl configured for the cluster
- Terraform >= 1.7.0

## Project Structure

```
efk-logging-eks/
  terraform/         - EFK Helm deployments
  manifests/
    fluent-bit/      - Custom Fluent Bit config
    kibana/          - Index patterns + dashboards
  scripts/           - deploy.sh, destroy.sh
```

## Deployment

```bash
chmod +x scripts/*.sh
./scripts/deploy.sh
```

## Accessing Kibana

```bash
kubectl port-forward svc/kibana-kibana 5601:5601 -n logging

# Open: http://localhost:5601
# Go to: Discover > Create index pattern: fluent-bit-*
```

## Log Queries (Kibana)

```
# All error logs
level: "error" OR log: *ERROR*

# Specific namespace
kubernetes.namespace_name: "default"

# Specific pod
kubernetes.pod_name: "my-app-*"

# Combined
kubernetes.namespace_name: "production" AND level: "error"
```

## Key Concepts

| Component | Role |
|-----------|------|
| Fluent Bit | Lightweight log shipper (DaemonSet on every node) |
| Elasticsearch | Search engine / log storage |
| Kibana | Visualization and log exploration UI |
| Index Pattern | Maps log indices to Kibana (e.g., fluent-bit-*) |
| ILM Policy | Automatic index rotation and deletion |

## Cleanup

```bash
./scripts/destroy.sh
```
