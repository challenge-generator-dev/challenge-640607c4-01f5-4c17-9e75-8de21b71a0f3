# La VPC delimita la red privada del servicio de notificaciones. El prefijo
# admitido queda entre /16 y /24 para que siempre exista espacio para las
# subredes, y la validacion se aplica antes de producir un plan aplicable.
locals {
  notifications_vpc_prefix_length = try(
    tonumber(element(split("/", var.vpc_cidr), 1)),
    null
  )

  notifications_vpc_tags = {
    Name        = "${var.project}-${var.environment}-vpc"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}