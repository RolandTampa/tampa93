locals {
  env    = var.environment
  org    = var.org
  region = var.aws_region

  name_prefix = "${local.org}-${local.env}"

  common_tags = {
    Environment = local.env
    Org         = local.org
    Region      = local.region
    ManagedBy   = "Terraform"
  }

  instance_type = var.environment_instances[var.environment]
  ami_id        = data.aws_ami.amazon_linux.id
}
