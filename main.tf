# Composición raíz del entorno de pruebas. Los módulos hijos reciben todos sus
# datos por entradas y no consultan variables globales ni archivos tfvars.

locals {
  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
      Service     = "notificaciones"
    },
    var.tags
  )

  vpc_name     = "${var.project_name}-${var.environment}-vpc"
  service_name = "${var.project_name}-${var.environment}-network"
  compute_name = "${var.project_name}-${var.environment}-compute"
}

module "identity" {
  source = "./modules/identity"
}

module "network_vpc" {
  source = "./modules/network/vpc"

  project_name         = var.project_name
  environment          = var.environment
  name                 = local.vpc_name
  cidr_block           = var.vpc_cidr
  vpc_cidr             = var.vpc_cidr
  common_tags          = local.common_tags
  tags                 = local.common_tags
  enable_dns_support   = true
  enable_dns_hostnames = "true"
  instance_tenancy     = "default"
}

module "network_service" {
  source = "./modules/network/service"

  project_name             = var.project_name
  environment              = var.environment
  subnet_cidr              = var.subnet_cidr
  availability_zone        = var.availability_zone
  enable_dns_support       = true
  enable_dns_hostnames     = true
  map_public_ip_on_launch  = false
  allowed_ingress_cidrs    = var.allowed_ingress_cidrs
  notification_vpc_cidr    = var.vpc_cidr
  notification_ami_id      = local.selected_ami_id
  notification_instance_type = var.instance_type
  notification_root_volume_size = var.root_volume_size
  notification_service_port = var.service_port

  tags = merge(
    local.common_tags,
    {
      Name      = local.service_name
      Component = "network-service"
    }
  )
}

module "compute" {
  source = "./modules/compute"

  project_name                       = var.project_name
  environment                        = var.environment
  name                               = local.compute_name
  instance_name                      = local.compute_name
  ami_id                             = local.selected_ami_id
  instance_type                      = var.instance_type
  vpc_id                             = module.network_vpc.vpc_id
  subnet_id                          = module.network_service.service_subnet_id
  availability_zone                  = var.availability_zone
  security_group_id                  = module.network_service.service_security_group_id
  security_group_ids                 = [module.network_service.service_security_group_id]
  vpc_security_group_ids             = [module.network_service.service_security_group_id]
  root_volume_size                   = var.root_volume_size
  volume_size                        = var.root_volume_size
  root_volume_type                   = "gp3"
  root_volume_encrypted              = true
  associate_public_ip_address        = false
  metadata_http_endpoint             = "enabled"
  metadata_http_tokens               = "required"
  metadata_http_put_response_hop_limit = 1
  monitoring                         = false

  tags = merge(
    local.common_tags,
    {
      Name      = local.compute_name
      Component = "notification-compute"
    }
  )
}

module "validation" {
  source = "./modules/validation"

  instance_id                  = module.compute.instance_id
  expected_state               = "running"
  expected_instance_state      = "running"
  expected_subnet_id           = module.network_service.service_subnet_id
  expected_security_group_ids  = toset([module.network_service.service_security_group_id])
  expected_security_group_id   = module.network_service.service_security_group_id
  validation_timeout_seconds   = 300
  timeout_seconds              = 300
}