# Pruebas de aceptacion de la fase f3: internet gateway, ruta publica y
# asociacion de la subred. Se ejecutan contra el modulo con el proveedor AWS
# simulado e identificadores ficticios inyectados por variables.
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

run "internet_gateway_adjunta_a_la_vpc" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id = "vpc-0123"
  }

  assert {
    condition     = aws_internet_gateway.notifications.vpc_id == "vpc-0123"
    error_message = "La internet gateway debe quedar adjunta a la VPC indicada."
  }

  assert {
    condition     = lookup(aws_internet_gateway.notifications.tags, "Service", "") == "notifications"
    error_message = "La internet gateway debe conservar las etiquetas del servicio de notificaciones."
  }
}

run "vpc_no_indicada_para_la_internet_gateway" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id = ""
  }

  expect_failures = [
    var.vpc_id,
  ]
}

run "ruta_predeterminada_y_asociacion_de_subred" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_id                 = "vpc-0123"
    route_destination_cidr = "0.0.0.0/0"
    internet_gateway_id    = "igw-0123"
    public_subnet_id       = "subnet-abc"
  }

  assert {
    condition = anytrue([
      for route in aws_route_table.public.route :
      route.cidr_block == "0.0.0.0/0" &&
      route.gateway_id == "igw-0123"
    ])
    error_message = "La tabla de rutas publica debe enrutar 0.0.0.0/0 hacia la internet gateway indicada."
  }

  assert {
    condition     = aws_route_table_association.public.subnet_id == "subnet-abc"
    error_message = "La tabla de rutas publica debe quedar asociada a la subred publica indicada."
  }
}

run "destino_de_ruta_invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    route_destination_cidr = "0.0.0.0/33"
  }

  expect_failures = [
    var.route_destination_cidr,
  ]
}

run "subred_publica_no_indicada_para_la_asociacion" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    public_subnet_id = ""
  }

  expect_failures = [
    var.public_subnet_id,
  ]
}