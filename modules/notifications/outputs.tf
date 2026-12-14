# Contrato de salida del modulo para la composicion raiz y las validaciones.
# Se conservan nombres cortos para el healthcheck y nombres explicitos para
# consumidores que necesitan distinguir la subred y la IP publica.

output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones."
  value       = aws_vpc.notifications.id
}

output "subnet_id" {
  description = "Identificador de la subred publica asociada al servicio."
  value       = aws_subnet.public.id
}

output "public_subnet_id" {
  description = "Identificador explicito de la subred publica para la raiz."
  value       = aws_subnet.public.id
}

output "security_group_id" {
  description = "Identificador del security group que protege la aplicacion."
  value       = aws_security_group.notifications.id
}

output "instance_id" {
  description = "Identificador de la instancia EC2 de notificaciones."
  value       = aws_instance.notifications.id
}

output "instance_public_ip" {
  description = "Direccion IPv4 publica asignada a la instancia para verificaciones externas."
  value       = aws_instance.notifications.public_ip
}

output "public_ip" {
  description = "Alias corto de la IP publica consumido por los scripts de healthcheck."
  value       = aws_instance.notifications.public_ip
}

output "internet_gateway_id" {
  description = "Identificador del internet gateway adjunto a la VPC del servicio."
  value       = aws_internet_gateway.notifications.id
}