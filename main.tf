# La raiz compone el modulo del servicio sin declarar recursos de red o computo.
locals {
  service_name = "notifications"

  common_tags = {
    Project     = var.service_config.project
    Environment = var.service_config.environment
    Service     = local.service_name
    ManagedBy   = "terraform"
  }
}

module "notifications" {
  source = "./modules/notifications"

  project                = var.service_config.project
  environment            = var.service_config.environment
  vpc_cidr               = var.service_config.vpc_cidr
  subnet_cidr            = var.service_config.subnet_cidr
  availability_zone      = var.service_config.availability_zone
  app_port               = var.service_config.app_port
  ingress_cidr           = var.service_config.ingress_cidr
  instance_type          = var.service_config.instance_type
  ami_id                 = var.service_config.ami_id
  route_destination_cidr = var.service_config.route_destination_cidr
}