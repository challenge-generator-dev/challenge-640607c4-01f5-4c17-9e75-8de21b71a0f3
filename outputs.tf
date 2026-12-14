output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones."
  value       = module.notifications.vpc_id
}

output "subnet_id" {
  description = "Identificador de la subred publica del servicio."
  value       = module.notifications.subnet_id
}

output "public_subnet_id" {
  description = "Identificador de la subred publica asociada a la tabla de rutas."
  value       = module.notifications.public_subnet_id
}

output "security_group_id" {
  description = "Identificador del security group que protege la instancia."
  value       = module.notifications.security_group_id
}

output "instance_id" {
  description = "Identificador de la instancia EC2 de notificaciones."
  value       = module.notifications.instance_id
}

output "instance_public_ip" {
  description = "Direccion IP publica asignada a la instancia, si esta disponible."
  value       = module.notifications.instance_public_ip
}

output "public_ip" {
  description = "Alias de la IP publica para consumidores del modulo raiz."
  value       = module.notifications.public_ip
}

output "internet_gateway_id" {
  description = "Identificador de la internet gateway asociada a la VPC."
  value       = module.notifications.internet_gateway_id
}

output "notifications_vpc_id" {
  description = "Identificador de VPC con nombre calificado para consumo entre stacks."
  value       = module.notifications.vpc_id
}

output "notifications_subnet_id" {
  description = "Identificador de subred con nombre calificado para consumo entre stacks."
  value       = module.notifications.subnet_id
}

output "notifications_security_group_id" {
  description = "Security group del servicio con nombre calificado para integraciones."
  value       = module.notifications.security_group_id
}

output "notifications_instance_id" {
  description = "Instancia del servicio con nombre calificado para validaciones externas."
  value       = module.notifications.instance_id
}

output "notifications_instance_public_ip" {
  description = "IP publica de la instancia para verificaciones posteriores al despliegue."
  value       = module.notifications.instance_public_ip
}

output "notifications_internet_gateway_id" {
  description = "Internet gateway del servicio para consumidores que validan conectividad."
  value       = module.notifications.internet_gateway_id
}

output "service_tags" {
  description = "Etiquetas comunes que identifican el proyecto, ambiente y servicio."
  value       = local.common_tags
}

output "aws_region" {
  description = "Region declarada para el despliegue del servicio."
  value       = var.aws_region
}