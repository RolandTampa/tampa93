module "vpc" {
  source = "./modules/vpc"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zones  = var.availability_zones
  name_prefix         = local.name_prefix
  common_tags         = local.common_tags
}

module "s3" {
  source = "./modules/s3"

  bucket_name        = var.s3_bucket_name
  versioning_enabled = var.s3_versioning_enabled
  common_tags        = local.common_tags
}

module "ec2" {
  source = "./modules/ec2"

  ami_id              = local.ami_id
  instance_type       = local.instance_type
  subnet_id           = module.vpc.public_subnet_id
  vpc_id              = module.vpc.vpc_id
  associate_public_ip = var.ec2_associate_public_ip
  name_prefix         = local.name_prefix
  common_tags         = local.common_tags
}

module "eks" {
  source = "./modules/eks"

  name_prefix        = local.name_prefix
  subnet_ids         = [module.vpc.public_subnet_id, module.vpc.private_subnet_id]
  kubernetes_version = var.kubernetes_version
  node_instance_type = local.instance_type
  desired_nodes      = var.instance_count
  min_nodes          = var.eks_min_nodes
  max_nodes          = var.instance_count + 1
  common_tags        = local.common_tags
}

# Phase 2: run `terraform apply -target=module.eks` before applying this module.
module "kubernetes" {
  source = "./modules/kubernetes"

  namespace         = var.app_namespace
  environment       = local.env
  app_name          = var.app_config.name
  app_version       = var.app_version
  container_image   = var.container_image
  container_port    = var.container_port
  replica_count     = var.instance_count
  health_check_path = var.health_check_path
  cpu_request       = var.cpu_request
  memory_request    = var.memory_request
  cpu_limit         = var.cpu_limit
  memory_limit      = var.memory_limit

  depends_on = [module.eks]
}
