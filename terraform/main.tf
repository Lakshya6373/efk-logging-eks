resource "kubernetes_namespace" "logging" {
  metadata {
    name = var.logging_namespace
    labels = {
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }
}

# Elasticsearch
resource "helm_release" "elasticsearch" {
  name       = "elasticsearch"
  namespace  = kubernetes_namespace.logging.metadata[0].name
  repository = "https://helm.elastic.co"
  chart      = "elasticsearch"
  version    = var.elasticsearch_version
  wait       = true
  timeout    = 600

  values = [file("${path.module}/values/elasticsearch.yaml")]
}

# Kibana
resource "helm_release" "kibana" {
  name       = "kibana"
  namespace  = kubernetes_namespace.logging.metadata[0].name
  repository = "https://helm.elastic.co"
  chart      = "kibana"
  version    = var.elasticsearch_version
  wait       = true
  timeout    = 300

  values = [file("${path.module}/values/kibana.yaml")]

  depends_on = [helm_release.elasticsearch]
}

# Fluent Bit
resource "helm_release" "fluent_bit" {
  name       = "fluent-bit"
  namespace  = kubernetes_namespace.logging.metadata[0].name
  repository = "https://fluent.github.io/helm-charts"
  chart      = "fluent-bit"
  version    = "0.46.0"
  wait       = true
  timeout    = 300

  values = [file("${path.module}/values/fluent-bit.yaml")]

  depends_on = [helm_release.elasticsearch]
}
