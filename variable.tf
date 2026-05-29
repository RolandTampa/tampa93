variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string
}

variable "environment" {
  description = "Deployment environment (e.g. dev, prod)"
  type        = string
  default     = "dev"
}

variable "org" {
  description = "Organisation name used in resource naming and tags"
  type        = string
  default     = "Asrc-federal"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "instance_count" {
  description = "Number of EC2 / EKS worker nodes to launch"
  type        = number
}

variable "availability_zones" {
  description = "List of availability zones (at least 2 required)"
  type        = list(string)
}

variable "environment_instances" {
  description = "Map of instance types per environment (keys: dev, prod)"
  type        = map(string)
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.29"
}

variable "eks_min_nodes" {
  description = "Minimum number of EKS worker nodes"
  type        = number
  default     = 1
}

variable "s3_bucket_name" {
  description = "Globally unique name for the S3 bucket"
  type        = string
}

variable "s3_versioning_enabled" {
  description = "Enable versioning on the S3 bucket"
  type        = bool
  default     = true
}

variable "ec2_associate_public_ip" {
  description = "Assign a public IP address to the EC2 instance"
  type        = bool
  default     = true
}

variable "app_namespace" {
  description = "Kubernetes namespace for the application"
  type        = string
  default     = "app"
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

variable "app_config" {
  description = "Application configuration object"
  type = object({
    name    = string
    port    = number
    enabled = bool
  })

  validation {
    condition     = var.app_config.port > 1024
    error_message = "Application port must be greater than 1024."
  }
}
