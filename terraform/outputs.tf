output "logging_namespace" {
  value = kubernetes_namespace.logging.metadata[0].name
}

output "elasticsearch_status" {
  value = helm_release.elasticsearch.status
}

output "kibana_status" {
  value = helm_release.kibana.status
}
