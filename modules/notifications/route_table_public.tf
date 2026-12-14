# Tabla de rutas publica del servicio de notificaciones.
# Publica la ruta IPv4 predeterminada hacia la internet gateway y asocia la
# tabla a la subred publica. Las dependencias se resuelven por variable
# cuando se inyectan (pruebas aisladas) o contra los recursos del modulo.
locals {
  notifications_public_route_table_tags = {
    Name        = "${var.project}-${var.environment}-notifications-public-rt"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }

  notifications_route_table_vpc_id            = coalesce(var.vpc_id, aws_vpc.notifications.id)
  notifications_route_table_gateway_id        = coalesce(var.internet_gateway_id, aws_internet_gateway.notifications.id)
  notifications_route_table_public_subnet_id  = coalesce(var.public_subnet_id, aws_subnet.public.id)
}

resource "aws_route_table" "public" {
  # TODO(reto): implementa este bloque
}

resource "aws_route_table_association" "public" {
  subnet_id      = local.notifications_route_table_public_subnet_id
  route_table_id = aws_route_table.public.id
}