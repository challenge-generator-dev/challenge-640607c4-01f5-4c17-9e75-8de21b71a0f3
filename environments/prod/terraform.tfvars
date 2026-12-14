# Valores NO sensibles del entorno productivo del servicio de notificaciones.
# Uso: terraform plan -var-file=environments/prod/terraform.tfvars
# El plan/apply se ejecuta en un entorno autorizado con AWS_PROFILE u OIDC;
# nunca se agregan access keys, tokens ni AMI privadas a este archivo.

aws_region = "us-east-1"

# Contrato unico consumido por el modulo raiz. Los rangos, el ingreso y el
# tipo de instancia son deliberadamente distintos de development.
service_config = {
  project     = "notifications"
  environment = "prod"

  # Red productiva con capacidad para crecimiento y aislamiento del rango
  # 10.20.0.0/24 usado en desarrollo; la subred esta contenida en la VPC.
  vpc_cidr          = "10.40.0.0/20"
  subnet_cidr       = "10.40.1.0/24"
  availability_zone = "us-east-1b"

  # Ingreso restringido al rango interno corporativo y al puerto de la
  # aplicacion. No se abre administracion, SSH ni acceso irrestricto.
  # Se conserva el puerto 8080 para mantener el contrato del servicio.
  app_port     = 8080
  ingress_cidr = "10.40.0.0/16"

  # Mayor capacidad para produccion dentro de la lista permitida por el
  # modulo. AMI publica de referencia para us-east-1, reemplazable por la
  # imagen aprobada del proceso de hardening de la organizacion.
  instance_type = "t3.medium"
  ami_id        = "ami-0c02fb55956c7d316"

  # Unica ruta predeterminada hacia la internet gateway; el filtrado de
  # entrada sigue siendo responsabilidad exclusiva del security group.
  route_destination_cidr = "0.0.0.0/0"
}