# La configuracion funcional se entrega como un unico objeto para que cada
# ambiente defina explicitamente sus valores en su archivo terraform.tfvars.
variable "service_config" {
  description = "Configuracion de red, seguridad y computo del servicio de notificaciones."
  type = object({
    project                = string
    environment            = string
    vpc_cidr               = string
    subnet_cidr            = string
    availability_zone      = string
    app_port               = number
    ingress_cidr           = string
    instance_type          = string
    ami_id                 = string
    route_destination_cidr = string
  })
  nullable = false

  validation {
    condition = (
      var.service_config.project != null &&
      length(trimspace(var.service_config.project)) >= 2 &&
      length(trimspace(var.service_config.project)) <= 40
    )
    error_message = "El proyecto debe tener entre 2 y 40 caracteres no vacios."
  }

  validation {
    condition = (
      var.service_config.environment != null &&
      contains(["dev", "staging", "prod"], var.service_config.environment)
    )
    error_message = "El entorno debe ser dev, staging o prod."
  }

  validation {
    condition     = can(cidrnetmask(var.service_config.vpc_cidr))
    error_message = "El CIDR de la VPC no tiene un formato valido."
  }

  validation {
    condition     = can(cidrnetmask(var.service_config.subnet_cidr))
    error_message = "El CIDR de la subred no tiene un formato valido."
  }

  validation {
    condition = (
      var.service_config.availability_zone != null &&
      can(regex("^[a-z]{2}(-[a-z]+)+-[0-9][a-z]$", var.service_config.availability_zone))
    )
    error_message = "La zona de disponibilidad debe tener un formato como us-east-1a."
  }

  validation {
    condition = (
      var.service_config.app_port != null &&
      var.service_config.app_port == floor(var.service_config.app_port) &&
      var.service_config.app_port >= 1 &&
      var.service_config.app_port <= 65535 &&
      var.service_config.app_port != 22
    )
    error_message = "El puerto de aplicacion debe ser un entero entre 1 y 65535, excluyendo el puerto administrativo 22."
  }

  validation {
    condition     = can(cidrnetmask(var.service_config.ingress_cidr))
    error_message = "El CIDR autorizado para ingreso no tiene un formato valido."
  }

  validation {
    condition = (
      var.service_config.instance_type != null &&
      contains(
        ["t2.micro", "t2.small", "t3.micro", "t3.small", "t3.medium"],
        var.service_config.instance_type
      )
    )
    error_message = "El tipo de instancia no esta en la lista permitida para este servicio."
  }

  validation {
    condition = (
      var.service_config.ami_id != null &&
      can(regex("^ami-[0-9a-f]{8,17}$", var.service_config.ami_id))
    )
    error_message = "La AMI debe ser un identificador valido con formato ami-xxxxxxxx."
  }

  validation {
    condition     = can(cidrnetmask(var.service_config.route_destination_cidr))
    error_message = "El CIDR de destino de la ruta no tiene un formato valido."
  }
}

# La region se mantiene fuera del objeto para poder reutilizar la misma
# configuracion funcional en distintos despliegues regionales.
variable "aws_region" {
  description = "Region de AWS donde se aprovisiona la infraestructura."
  type        = string
  nullable    = false

  validation {
    condition = (
      var.aws_region != null &&
      can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.aws_region))
    )
    error_message = "La region debe tener un formato valido de AWS, por ejemplo us-east-1."
  }
}