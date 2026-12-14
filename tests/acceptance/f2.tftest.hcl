# Pruebas de aceptacion de la fase f2: subred publica, security group e
# instancia. Se ejecutan contra el modulo con el proveedor AWS simulado,
# sin credenciales ni aprovisionamiento real.
mock_provider "aws" {
  mock_resource "aws_vpc" {
    mock_data = {
      id = "vpc-0123456789abcdef0"
    }
  }

  mock_resource "aws_subnet" {
    mock_data = {
      id = "subnet-0123456789abcdef0"
    }
  }

  mock_resource "aws_security_group" {
    mock_data = {
      id  = "sg-0123456789abcdef0"
      arn = "arn:aws:ec2:us-east-1:123456789012:security-group/sg-0123456789abcdef0"
    }
  }

  mock_resource "aws_instance" {
    mock_data = {
      id = "i-0123456789abcdef0"
    }
  }

  mock_resource "aws_internet_gateway" {
    mock_data = {
      id = "igw-0123456789abcdef0"
    }
  }

  mock_resource "aws_route_table" {
    mock_data = {
      id = "rtb-0123456789abcdef0"
    }
  }
}

variables {
  project               = "notifications"
  environment           = "dev"
  vpc_cidr              = "10.20.0.0/16"
  subnet_cidr           = "10.20.1.0/24"
  availability_zone     = "us-east-1a"
  app_port              = 8080
  ingress_cidr          = "10.20.0.0/16"
  instance_type         = "t3.micro"
  ami_id                = "ami-0123456789abcdef0"
  route_destination_cidr = "0.0.0.0/0"
}

run "subred_publica_enlazada_a_la_vpc" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id            = "vpc-0123"
    subnet_cidr       = "10.20.1.0/24"
    availability_zone = "us-east-1a"
  }

  assert {
    condition     = aws_subnet.public.vpc_id == "vpc-0123"
    error_message = "La subred publica debe quedar asociada a la VPC indicada."
  }

  assert {
    condition     = aws_subnet.public.cidr_block == "10.20.1.0/24"
    error_message = "La subred publica debe conservar el CIDR solicitado."
  }

  assert {
    condition     = aws_subnet.public.availability_zone == "us-east-1a"
    error_message = "La subred publica debe ubicarse en la zona de disponibilidad indicada."
  }

  assert {
    condition     = aws_subnet.public.map_public_ip_on_launch == true
    error_message = "La subred publica debe asignar IP publica automaticamente al lanzar instancias."
  }
}

run "cidr_de_subred_invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    subnet_cidr = "10.20.1.0/33"
  }

  expect_failures = [
    var.subnet_cidr,
  ]
}

run "security_group_de_minimo_privilegio" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    app_port     = 8080
    ingress_cidr = "10.20.0.0/16"
  }

  assert {
    condition = (
      length(aws_security_group.notifications.ingress) == 1 &&
      alltrue([
        for rule in aws_security_group.notifications.ingress :
        rule.protocol == "tcp" &&
        rule.from_port == 8080 &&
        rule.to_port == 8080 &&
        contains(rule.cidr_blocks, "10.20.0.0/16") &&
        !contains(rule.cidr_blocks, "0.0.0.0/0")
      ])
    )
    error_message = "El unico ingreso permitido es TCP 8080 desde el CIDR autorizado, sin reglas abiertas a 0.0.0.0/0."
  }
}

run "puerto_de_aplicacion_fuera_de_rango" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    app_port = 70000
  }

  expect_failures = [
    var.app_port,
  ]
}

run "instancia_integrada_a_la_subred_y_al_security_group" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    ami_id            = "ami-0123456789abcdef0"
    instance_type     = "t3.micro"
    subnet_id         = "subnet-abc"
    security_group_id = "sg-123"
  }

  assert {
    condition     = aws_instance.notifications.ami == "ami-0123456789abcdef0"
    error_message = "La instancia debe usar exactamente la AMI solicitada."
  }

  assert {
    condition     = aws_instance.notifications.instance_type == "t3.micro"
    error_message = "La instancia debe usar exactamente el tipo solicitado."
  }

  assert {
    condition     = aws_instance.notifications.subnet_id == "subnet-abc"
    error_message = "La instancia debe ubicarse en la subred inyectada."
  }

  assert {
    condition     = contains(aws_instance.notifications.vpc_security_group_ids, "sg-123")
    error_message = "La instancia debe quedar asociada al security group inyectado."
  }

  assert {
    condition     = lookup(aws_instance.notifications.tags, "Service", "") == "notifications"
    error_message = "La instancia debe conservar el etiquetado del servicio de notificaciones."
  }
}

run "tipo_de_instancia_no_permitido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    instance_type = "m5.large"
  }

  expect_failures = [
    var.instance_type,
  ]
}