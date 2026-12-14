# Internet gateway del servicio de notificaciones.
# Se adjunta a la VPC inyectada por variable (pruebas aisladas) o, en su
# ausencia, a la VPC interna del modulo. La validacion del identificador
# vive en variables.tf para que un vpc_id vacio detenga el plan.
locals {
  notifications_internet_gateway_tags = {
    Name        = "${var.project}-${var.environment}-notifications-igw"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }

  notifications_internet_gateway_vpc_id = coalesce(var.vpc_id, aws_vpc.notifications.id)
}

resource "aws_internet_gateway" "notifications" {
  # TODO(reto): implementa este bloque
}