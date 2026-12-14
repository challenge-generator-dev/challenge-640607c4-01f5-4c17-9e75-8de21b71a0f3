# Instancia de computo del servicio de notificaciones. Recibe la AMI y el tipo
# por variables, se integra a la subred publica y al security group del modulo,
# y admite identificadores inyectados para probar el plan sin crear recursos.
locals {
  notifications_instance_tags = {
    Name        = "${var.project}-${var.environment}-notifications"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }
}

resource "aws_instance" "notifications" {
  # TODO(reto): implementa este bloque
}