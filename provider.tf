terraform {
  required_version = ">=1.14.8"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.31"
    }
  }
}

provider "aws" {
  profile = "rta"
  region  = var.aws_region
}

# Kubernetes provider is configured from EKS module outputs.
# Run `terraform apply -target=module.eks` first, then `terraform apply` for k8s resources.
provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority)

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "aws"
    args        = ["eks", "get-token", "--cluster-name", module.eks.cluster_name, "--region", var.aws_region]
  }
}
