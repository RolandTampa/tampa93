aws_region     = "us-east-1"
environment    = "dev"
org            = "Asrc-federal"
instance_count = 2

vpc_cidr            = "10.0.0.0/16"
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"

availability_zones = ["us-east-1a", "us-east-1b"]

environment_instances = {
  dev  = "t3.medium"
  prod = "t3.medium"
}

kubernetes_version = "1.29"
eks_min_nodes      = 1

s3_bucket_name        = "my-tf-test-bucket-art"
s3_versioning_enabled = true

ec2_associate_public_ip = true

app_namespace     = "app"
app_version       = "1.0.0"
container_image   = "nginx:1.27"
container_port    = 80
health_check_path = "/"
cpu_request       = "250m"
memory_request    = "256Mi"
cpu_limit         = "500m"
memory_limit      = "512Mi"

app_config = {
  name    = "my-app"
  port    = 8080
  enabled = true
}
