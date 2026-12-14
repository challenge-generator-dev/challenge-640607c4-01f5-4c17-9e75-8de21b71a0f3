# Subred publica del servicio. La VPC se toma de la variable inyectada cuando
# se prueba la pieza de forma aislada; en el modulo completo se resuelve desde
# la VPC propia. La IP publica automatica se limita a esta capa de exposicion.
locals {
  notifications_subnet_tags = {
    Name        = "${var.project}-${var.environment}-public-subnet"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
    Tier        = "public"
  }
}

resource "aws_subnet" "public" {
  # TODO(reto): implementa este bloque
}