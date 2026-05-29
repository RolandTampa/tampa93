variable "namespace" {
  description = "Kubernetes namespace for all resources"
  type        = string
  default     = "app"
}

variable "environment" {
  description = "Environment label applied to the namespace"
  type        = string
  default     = "dev"
}

variable "app_name" {
  description = "Application name — used as the deployment and service name prefix"
  type        = string
}

variable "app_version" {
  description = "Application version label"
  type        = string
  default     = "1.0.0"
}

variable "container_image" {
  description = "Container image to run (e.g. nginx:1.27)"
  type        = string
  default     = "nginx:1.27"
}

variable "container_port" {
  description = "Port the container listens on"
  type        = number
  default     = 80
}

variable "replica_count" {
  description = "Number of pod replicas"
  type        = number
  default     = 2
}

variable "health_check_path" {
  description = "HTTP path used for liveness and readiness probes"
  type        = string
  default     = "/"
}

variable "cpu_request" {
  description = "CPU request per pod (e.g. 250m)"
  type        = string
  default     = "250m"
}

variable "memory_request" {
  description = "Memory request per pod (e.g. 256Mi)"
  type        = string
  default     = "256Mi"
}

variable "cpu_limit" {
  description = "CPU limit per pod (e.g. 500m)"
  type        = string
  default     = "500m"
}

variable "memory_limit" {
  description = "Memory limit per pod (e.g. 512Mi)"
  type        = string
  default     = "512Mi"
}
