# -----------------------------------------------
# VPC
# -----------------------------------------------
output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = module.vpc.public_subnet_id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = module.vpc.private_subnet_id
}

# -----------------------------------------------
# S3
# -----------------------------------------------
output "s3_bucket_id" {
  description = "S3 bucket name"
  value       = module.s3.bucket_id
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = module.s3.bucket_arn
}

# -----------------------------------------------
# EC2
# -----------------------------------------------
output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "EC2 public IP"
  value       = module.ec2.public_ip
}

# -----------------------------------------------
# EKS
# -----------------------------------------------
output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = module.eks.cluster_endpoint
}

output "eks_node_group_status" {
  description = "EKS node group status"
  value       = module.eks.node_group_status
}

# -----------------------------------------------
# Kubernetes (Pods / Services)
# -----------------------------------------------
output "k8s_namespace" {
  description = "Kubernetes namespace"
  value       = module.kubernetes.namespace
}

output "k8s_deployment_name" {
  description = "Kubernetes Deployment name"
  value       = module.kubernetes.deployment_name
}

output "k8s_load_balancer_hostname" {
  description = "External NLB hostname for the application"
  value       = module.kubernetes.load_balancer_hostname
}
