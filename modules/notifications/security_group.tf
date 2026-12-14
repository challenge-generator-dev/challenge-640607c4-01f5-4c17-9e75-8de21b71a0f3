# El security group expresa el minimo privilegio del servicio: un unico
# ingreso TCP al puerto de aplicacion desde el CIDR autorizado. No se abre SSH
# ni se permite ingreso irrestringido, y la salida queda acotada a esa red.
locals {
  notifications_security_group_tags = {
    Name        = "${var.project}-${var.environment}-notifications-sg"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }
}

resource "aws_security_group" "notifications" {
  # TODO(reto): implementa este bloque
}