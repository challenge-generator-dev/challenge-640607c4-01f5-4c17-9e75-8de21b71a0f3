# Variables funcionales del modulo. No tienen valores por defecto: la raiz
# debe suministrar los valores provenientes del tfvars del ambiente.
variable "project" {
  description = "Nombre corto del proyecto utilizado en nombres y etiquetas."
  type        = string
  nullable    = false

  validation {
    condition = (
      var.project != null &&
      length(trimspace(var.project)) >= 2 &&
      length(trimspace(var.project)) <= 40
    )
    error_message = "El proyecto debe tener entre 2 y 40 caracteres no vacios."
  }
}

variable "environment" {
  description = "Ambiente de despliegue del servicio de notificaciones."
  type        = string
  nullable    = false

  validation {
    condition = (
      var.environment != null &&
      contains(["dev", "staging", "prod"], var.environment)
    )
    error_message = "El entorno debe ser dev, staging o prod."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "El CIDR de la VPC no tiene un formato valido."
  }
}

variable "subnet_cidr" {
  description = "Bloque CIDR de la subred publica del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.subnet_cidr))
    error_message = "El CIDR de la subred no tiene un formato valido."
  }
}

variable "availability_zone" {
  description = "Zona de disponibilidad donde se ubica la subred publica."
  type        = string
  nullable    = false

  validation {
    condition = (
      var.availability_zone != null &&
      can(regex("^[a-z]{2}(-[a-z]+)+-[0-9][a-z]$", var.availability_zone))
    )
    error_message = "La zona de disponibilidad debe tener un formato como us-east-1a."
  }
}

variable "app_port" {
  description = "Puerto TCP en el que la aplicacion recibe trafico."
  type        = number
  nullable    = false

  validation {
    condition = (
      var.app_port != null &&
      var.app_port == floor(var.app_port) &&
      var.app_port >= 1 &&
      var.app_port <= 65535 &&
      var.app_port != 22
    )
    error_message = "El puerto de aplicacion debe ser un entero entre 1 y 65535, excluyendo el puerto administrativo 22."
  }
}

variable "ingress_cidr" {
  description = "CIDR autorizado para acceder unicamente al puerto de aplicacion."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.ingress_cidr))
    error_message = "El CIDR autorizado para ingreso no tiene un formato valido."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 permitido para el servicio."
  type        = string
  nullable    = false

  validation {
    condition = (
      var.instance_type != null &&
      contains(
        ["t2.micro", "t2.small", "t3.micro", "t3.small", "t3.medium"],
        var.instance_type
      )
    )
    error_message = "El tipo de instancia no esta en la lista permitida para este servicio."
  }
}

variable "ami_id" {
  description = "Identificador de la AMI utilizada por la instancia del servicio."
  type        = string
  nullable    = false

  validation {
    condition = (
      var.ami_id != null &&
      can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    )
    error_message = "La AMI debe ser un identificador valido con formato ami-xxxxxxxx."
  }
}

variable "route_destination_cidr" {
  description = "CIDR de destino para la ruta publica de salida."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.route_destination_cidr))
    error_message = "El CIDR de destino de la ruta no tiene un formato valido."
  }
}

# Dependencias opcionales: cuando se inyectan permiten probar cada pieza con
# recursos simulados; cuando son null, el modulo resuelve sus propios recursos.
variable "vpc_id" {
  description = "Identificador opcional de una VPC existente para pruebas aisladas."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.vpc_id == null ? true : length(trimspace(var.vpc_id)) > 0
    error_message = "Si se suministra vpc_id, no puede ser una cadena vacia."
  }
}

variable "subnet_id" {
  description = "Identificador opcional de una subred existente para la instancia."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.subnet_id == null ? true : length(trimspace(var.subnet_id)) > 0
    error_message = "Si se suministra subnet_id, no puede ser una cadena vacia."
  }
}

variable "public_subnet_id" {
  description = "Identificador opcional de la subred publica para la asociacion de rutas."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.public_subnet_id == null ? true : length(trimspace(var.public_subnet_id)) > 0
    error_message = "Si se suministra public_subnet_id, no puede ser una cadena vacia."
  }
}

variable "security_group_id" {
  description = "Identificador opcional de un security group existente para la instancia."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.security_group_id == null ? true : length(trimspace(var.security_group_id)) > 0
    error_message = "Si se suministra security_group_id, no puede ser una cadena vacia."
  }
}

variable "internet_gateway_id" {
  description = "Identificador opcional de un internet gateway existente para la ruta publica."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.internet_gateway_id == null ? true : length(trimspace(var.internet_gateway_id)) > 0
    error_message = "Si se suministra internet_gateway_id, no puede ser una cadena vacia."
  }
}