# Pruebas de aceptacion de la fase f1 sobre la pieza p1 (aws_vpc.notifications).
# Se ejecutan contra el modulo con el proveedor AWS simulado: solo validan y
# planifican, sin credenciales ni llamadas reales.
mock_provider "aws" {}

variables {
  project                = "notifications"
  environment            = "dev"
  vpc_cidr               = "10.20.0.0/16"
  subnet_cidr            = "10.20.1.0/24"
  availability_zone      = "us-east-1a"
  app_port               = 8080
  ingress_cidr           = "10.20.0.0/16"
  instance_type          = "t3.micro"
  ami_id                 = "ami-0123456789abcdef0"
  route_destination_cidr = "0.0.0.0/0"
}

run "VPC valida con DNS y etiquetas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe planificarse con el CIDR 10.20.0.0/16."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support == true
    error_message = "La VPC debe habilitar el soporte DNS."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_hostnames == true
    error_message = "La VPC debe habilitar los nombres de host DNS."
  }

  assert {
    condition     = aws_vpc.notifications.tags["Project"] == "notifications"
    error_message = "La etiqueta Project debe provenir de la variable de proyecto."
  }

  assert {
    condition     = aws_vpc.notifications.tags["Environment"] == "dev"
    error_message = "La etiqueta Environment debe reflejar el entorno de despliegue."
  }
}

run "CIDR de VPC malformado" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [
    var.vpc_cidr
  ]
}

run "CIDR de VPC sin espacio para subredes" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_cidr = "10.20.0.0/28"
  }

  expect_failures = [
    aws_vpc.notifications
  ]
}

run "Entorno vacio" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    environment = ""
  }

  expect_failures = [
    var.environment
  ]
}