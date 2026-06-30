variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "devops-lab"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "logging_namespace" {
  description = "Namespace for logging stack"
  type        = string
  default     = "logging"
}

variable "elasticsearch_version" {
  description = "Elasticsearch Helm chart version"
  type        = string
  default     = "8.5.1"
}
