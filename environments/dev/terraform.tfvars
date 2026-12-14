# Valores NO sensibles del entorno de desarrollo del servicio de notificaciones.
# Uso: terraform plan -var-file=environments/dev/terraform.tfvars
# Las credenciales y la region del proveedor se resuelven fuera del repositorio
# mediante AWS_PROFILE/AWS_REGION u OIDC en CI. Este archivo no contiene secretos.

aws_region = "us-east-1"

# Contrato unico que consume el modulo raiz; no se definen valores por defecto
# en variables.tf para que este tfvars sea siempre la fuente del ambiente.
service_config = {
  project     = "notifications"
  environment = "dev"

  # Red acotada para desarrollo: una VPC /24 y una subred publica /26 con
  # margen para recursos de soporte sin solapar el rango productivo.
  vpc_cidr          = "10.20.0.0/24"
  subnet_cidr       = "10.20.0.0/26"
  availability_zone = "us-east-1a"

  # Ingreso minimo: solo el puerto de aplicacion y unicamente desde el CIDR
  # de la propia VPC. No se habilita SSH ni ingreso 0.0.0.0/0.
  app_port     = 8080
  ingress_cidr = "10.20.0.0/24"

  # Computo pequeno permitido por el modulo para este ambiente. La AMI es
  # publica de Amazon Linux 2 en us-east-1; puede sustituirse por una AMI
  # publica o corporativa aprobada sin versionar credenciales.
  instance_type = "t3.micro"
  ami_id        = "ami-0c02fb55956c7d316"

  # Ruta de salida por defecto hacia la internet gateway del modulo; esta
  # ruta no abre ingreso y no reemplaza las reglas del security group.
  route_destination_cidr = "0.0.0.0/0"
}