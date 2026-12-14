# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/notifications/vpc.tf` — La pieza p1 (Diseño de red base con validaciones, DNS y etiquetado consistente, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/subnet_public.tf` — La pieza p2 (Segmentación de red y parametrización de subredes públicas, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/security_group.tf` — La pieza p3 (Diseño de controles de red con mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/instance.tf` — La pieza p4 (Definición de cómputo integrable con red y controles de seguridad, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/internet_gateway.tf` — La pieza p5 (Composición de conectividad externa y validación de dependencias, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/route_table_public.tf` — La pieza p6 (Enrutamiento público y cierre verificable de la topología, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e c1-3)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de Infraestructura con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración Inicial — objetivo: Configurar el entorno de Terraform y definir la estructura básica del proyecto. — entregable (NO resolver): Configuración base de Terraform y módulo de red con una VPC implementada en su propio archivo, acompañada de pruebas de validación y plan.
- Fase 2: Definición de la Infraestructura — objetivo: Definir los recursos de red y computo necesarios para el servicio de notificaciones. — entregable (NO resolver): Archivos de configuración de Terraform que definen la infraestructura de red y computo para el servicio de notificaciones.
- Fase 3: Despliegue y Validación — objetivo: Desplegar la infraestructura definida y validar su funcionamiento. — entregable (NO resolver): Topología completa con salida a Internet y asociación de enrutamiento, verificada mediante pruebas automatizadas y lista para aplicarse en una cuenta AWS sandbox.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: variables.tf ===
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

// === ARCHIVO: modules/notifications/variables.tf ===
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

// === ARCHIVO: modules/notifications/vpc.tf ===
# La VPC delimita la red privada del servicio de notificaciones. El prefijo
# admitido queda entre /16 y /24 para que siempre exista espacio para las
# subredes, y la validacion se aplica antes de producir un plan aplicable.
locals {
  notifications_vpc_prefix_length = try(
    tonumber(element(split("/", var.vpc_cidr), 1)),
    null
  )

  notifications_vpc_tags = {
    Name        = "${var.project}-${var.environment}-vpc"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/subnet_public.tf ===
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

// === ARCHIVO: modules/notifications/security_group.tf ===
# El security group expresa el minimo privilegio del servicio: un unico
# ingreso TCP al puerto de aplicacion desde el CIDR autorizado. No se abre SSH
# ni se permite ingreso irrestringido, y la salida queda acotada a esa red.
locals {
  notifications_security_group_tags = {
    Name        = "${var.project}-${var.environment}-notifications-sg"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }
}

resource "aws_security_group" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/instance.tf ===
# Instancia de computo del servicio de notificaciones. Recibe la AMI y el tipo
# por variables, se integra a la subred publica y al security group del modulo,
# y admite identificadores inyectados para probar el plan sin crear recursos.
locals {
  notifications_instance_tags = {
    Name        = "${var.project}-${var.environment}-notifications"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }
}

resource "aws_instance" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/internet_gateway.tf ===
# Internet gateway del servicio de notificaciones.
# Se adjunta a la VPC inyectada por variable (pruebas aisladas) o, en su
# ausencia, a la VPC interna del modulo. La validacion del identificador
# vive en variables.tf para que un vpc_id vacio detenga el plan.
locals {
  notifications_internet_gateway_tags = {
    Name        = "${var.project}-${var.environment}-notifications-igw"
    Project     = var.project
    Environment = var.environment
    Service     = "notifications"
    ManagedBy   = "terraform"
  }

  notifications_internet_gateway_vpc_id = coalesce(var.vpc_id, aws_vpc.notifications.id)
}

resource "aws_internet_gateway" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/notifications/route_table_public.tf ===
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

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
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

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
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

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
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

// === ARCHIVO: modules/notifications/outputs.tf ===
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

// === ARCHIVO: environments/dev/terraform.tfvars ===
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

// === ARCHIVO: environments/prod/terraform.tfvars ===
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

// === ARCHIVO: scripts/validate.sh ===
#!/usr/bin/env bash
# Ejecuta las validaciones que no requieren estado remoto ni credenciales de AWS.
# TFLint y Checkov deben estar instalados; el script se detiene ante el primer fallo.

set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TF_DIR="${TF_DIR:-${REPO_ROOT}}"

export TF_IN_AUTOMATION=1
export TF_INPUT=0
export CHECKPOINT_DISABLE=1
export AWS_EC2_METADATA_DISABLED=true

log() {
  printf '[validate] %s\n' "$*"
}

die() {
  printf '[validate] ERROR: %s\n' "$*" >&2
  exit 1
}

trap 'printf "[validate] ERROR: command failed near line %s.\n" "${LINENO}" >&2' ERR

require_command() {
  command -v "$1" >/dev/null 2>&1 ||
    die "Required command '$1' was not found. Install Terraform, TFLint and Checkov before running this script."
}

for command_name in terraform tflint checkov; do
  require_command "${command_name}"
done

log "Checking Terraform formatting in ${TF_DIR}"
terraform -chdir="${TF_DIR}" fmt -check -recursive -diff

# El backend se omite deliberadamente para que la validacion no dependa de S3,
# DynamoDB, perfiles locales ni variables de credenciales del proveedor AWS.
log "Initializing providers and modules without configuring a backend"
terraform -chdir="${TF_DIR}" init -backend=false -input=false -no-color

log "Validating Terraform configuration and provider schemas"
terraform -chdir="${TF_DIR}" validate -no-color

log "Running TFLint over the root module and its child modules"
(
  cd "${TF_DIR}"
  if [[ -f .tflint.hcl || -f .tflint.json ]]; then
    tflint --init
  fi
  tflint --recursive --format=compact --minimum-failure-severity=warning
)

log "Running Checkov static analysis for Terraform"
(
  cd "${TF_DIR}"
  checkov \
    --directory . \
    --framework terraform \
    --quiet \
    --compact \
    --skip-path .terraform \
    --skip-path .git
)

log "Formatting, initialization, validation and static analysis completed successfully"

// === ARCHIVO: scripts/healthcheck.sh ===
#!/usr/bin/env bash
# Comprueba la infraestructura ya desplegada usando los outputs de Terraform
# y las APIs de solo lectura de EC2. No ejecuta plan, apply ni refresh.

set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TF_DIR="${TF_DIR:-${REPO_ROOT}}"

# El scaffold fija el provider en us-east-1; el entorno permite usar otra region
# cuando el proyecto se extiende a un despliegue regional diferente.
AWS_REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-us-east-1}}"
INSTANCE_ID="${INSTANCE_ID:-}"
TARGET_HOST="${TARGET_HOST:-${APP_HOST:-}}"
APP_PORT="${APP_PORT:-}"
TCP_TIMEOUT_SECONDS="${TCP_TIMEOUT_SECONDS:-5}"
ADMIN_PORTS_JSON='[22, 3389, 5985, 5986]'

export AWS_PAGER=""
export AWS_CLI_AUTO_PROMPT=off

log() {
  printf '[healthcheck] %s\n' "$*"
}

die() {
  printf '[healthcheck] ERROR: %s\n' "$*" >&2
  exit 1
}

trap 'printf "[healthcheck] ERROR: command failed near line %s.\n" "${LINENO}" >&2' ERR

require_command() {
  command -v "$1" >/dev/null 2>&1 ||
    die "Required command '$1' was not found. Install Terraform, AWS CLI, jq and netcat before running this script."
}

for command_name in terraform aws jq nc; do
  require_command "${command_name}"
done

if [[ ! "${TCP_TIMEOUT_SECONDS}" =~ ^[1-9][0-9]*$ ]]; then
  die "TCP_TIMEOUT_SECONDS must be a positive integer."
fi

# La salida completa se conserva en memoria para localizar outputs anidados sin
# acoplar el script a nombres concretos de outputs del modulo.
log "Reading Terraform outputs from ${TF_DIR}"
if ! TF_OUTPUTS="$(terraform -chdir="${TF_DIR}" output -json)"; then
  die "Unable to read Terraform outputs. Initialize the backend and select the deployed workspace first."
fi

if ! jq -e 'type == "object" and length > 0' >/dev/null 2>&1 <<<"${TF_OUTPUTS}"; then
  die "Terraform returned no outputs. Apply the infrastructure before running the health check."
fi

if [[ -z "${INSTANCE_ID}" ]]; then
  INSTANCE_ID="$(
    jq -er '
      [.. | strings | select(test("^i-[0-9a-f]{8,17}$"))]
      | first // empty
    ' <<<"${TF_OUTPUTS}"
  )" || true
fi

if [[ -z "${INSTANCE_ID}" ]]; then
  die "No EC2 instance identifier was found in Terraform outputs. Set INSTANCE_ID explicitly."
fi

if [[ ! "${INSTANCE_ID}" =~ ^i-[0-9a-f]{8,17}$ ]]; then
  die "INSTANCE_ID has an invalid format: ${INSTANCE_ID}"
fi

log "Describing EC2 instance ${INSTANCE_ID} in ${AWS_REGION}"
if ! INSTANCE_JSON="$(
  aws ec2 describe-instances \
    --region "${AWS_REGION}" \
    --instance-ids "${INSTANCE_ID}" \
    --query 'Reservations[0].Instances[0]' \
    --output json
)"; then
  die "AWS could not describe instance ${INSTANCE_ID}. Check credentials, region and IAM permissions."
fi

if ! jq -e --arg id "${INSTANCE_ID}" \
  'type == "object" and .InstanceId == $id' >/dev/null 2>&1 <<<"${INSTANCE_JSON}"; then
  die "Instance ${INSTANCE_ID} does not exist in region ${AWS_REGION}."
fi

INSTANCE_STATE="$(jq -r '.State.Name // "unknown"' <<<"${INSTANCE_JSON}")"
if [[ "${INSTANCE_STATE}" != "running" ]]; then
  die "Instance ${INSTANCE_ID} is not running; current state is ${INSTANCE_STATE}."
fi

log "Checking EC2 system and instance status checks"
if ! STATUS_JSON="$(
  aws ec2 describe-instance-status \
    --region "${AWS_REGION}" \
    --instance-ids "${INSTANCE_ID}" \
    --include-all-instances \
    --query 'InstanceStatuses[0]' \
    --output json
)"; then
  die "AWS could not retrieve instance status checks for ${INSTANCE_ID}."
fi

SYSTEM_STATUS="$(jq -r 'if type == "object" then .SystemStatus.Status // "unknown" else "unknown" end' <<<"${STATUS_JSON}")"
INSTANCE_STATUS_CHECK="$(jq -r 'if type == "object" then .InstanceStatus.Status // "unknown" else "unknown" end' <<<"${STATUS_JSON}")"

if [[ "${SYSTEM_STATUS}" != "ok" || "${INSTANCE_STATUS_CHECK}" != "ok" ]]; then
  die "Instance status checks are not healthy: system=${SYSTEM_STATUS}, instance=${INSTANCE_STATUS_CHECK}."
fi

log "Instance is running and both status checks are ok"

SECURITY_GROUP_IDS=()
while IFS= read -r security_group_id; do
  if [[ -n "${security_group_id}" ]]; then
    SECURITY_GROUP_IDS+=("${security_group_id}")
  fi
done < <(
  jq -r '
    [.SecurityGroups[]?.GroupId // empty]
    | unique
    | .[]
  ' <<<"${INSTANCE_JSON}"
)

if ((${#SECURITY_GROUP_IDS[@]} == 0)); then
  die "Instance ${INSTANCE_ID} has no attached security groups to validate."
fi

if ! SECURITY_GROUPS_JSON="$(
  aws ec2 describe-security-groups \
    --region "${AWS_REGION}" \
    --group-ids "${SECURITY_GROUP_IDS[@]}" \
    --query 'SecurityGroups' \
    --output json
)"; then
  die "AWS could not describe the security groups attached to ${INSTANCE_ID}."
fi

if ! jq -e 'type == "array" and length > 0' >/dev/null 2>&1 <<<"${SECURITY_GROUPS_JSON}"; then
  die "The attached security group identifiers did not return any security groups."
fi

# Se consideran administracion SSH, RDP y WinRM. Un protocolo -1 abierto a
# Internet tambien es invalido porque expone implicitamente todos esos puertos.
ADMIN_VIOLATIONS="$(
  jq -c --argjson admin_ports "${ADMIN_PORTS_JSON}" '
    def exposes_admin_port($from; $to):
      any($admin_ports[]; . >= $from and . <= $to);

    [
      .SecurityGroups[]? as $sg
      | $sg.IpPermissions[]? as $rule
      | [
          ($rule.IpRanges // [])[]
          | .CidrIp
          | select(. == "0.0.0.0/0")
        ] as $public_ipv4
      | [
          ($rule.Ipv6Ranges // [])[]
          | .CidrIpv6
          | select(. == "::/0")
        ] as $public_ipv6
      | select(($public_ipv4 | length) > 0 or ($public_ipv6 | length) > 0)
      | ($rule.IpProtocol // "-1") as $protocol
      | ($rule.FromPort // 0) as $from
      | ($rule.ToPort // 65535) as $to
      | select(
          ($protocol == "-1" or $protocol == "all")
          or (
            ($protocol == "tcp" or $protocol == "6")
            and exposes_admin_port($from; $to)
          )
        )
      | {
          security_group_id: $sg.GroupId,
          protocol: $protocol,
          from_port: $from,
          to_port: $to,
          public_sources: ($public_ipv4 + $public_ipv6)
        }
    ]
  ' <<<"${SECURITY_GROUPS_JSON}"
)"

if [[ "${ADMIN_VIOLATIONS}" != "[]" ]]; then
  jq . <<<"${ADMIN_VIOLATIONS}" >&2
  die "Public ingress exposes administrative ports on at least one attached security group."
fi

log "No public ingress rule exposes SSH, RDP or WinRM"

# Primero se busca un output cuyo nombre termine en app_port, application_port
# o service_port. Si no existe, el puerto unico no administrativo del security
# group permite validar el diseno sin conocer el nombre del output.
if [[ -z "${APP_PORT}" ]]; then
  APP_PORT="$(
    jq -er '
      first(
        .. | objects
        | to_entries[]?
        | select(.key | test("(^|_)(app|application|service)(_|-)?port$"; "i"))
        | .value
        | if type == "object" and has("value") then .value else . end
        | select(type == "number" and . == floor and . >= 1 and . <= 65535)
      ) // empty
    ' <<<"${TF_OUTPUTS}"
  )" || true
fi

if [[ -z "${APP_PORT}" ]]; then
  APP_PORT="$(
    jq -er '
      [
        .SecurityGroups[]?.IpPermissions[]?
        | select((.IpProtocol // "") == "tcp")
        | select(.FromPort != null and .ToPort != null)
        | select(.FromPort == .ToPort)
        | .FromPort
        | select(. >= 1 and . <= 65535)
        | select(. != 22 and . != 3389 and . != 5985 and . != 5986)
      ]
      | unique
      | if length == 1 then .[0] else empty end
    ' <<<"${SECURITY_GROUPS_JSON}"
  )" || true
fi

if [[ -z "${APP_PORT}" ]]; then
  die "Unable to determine the application port. Set APP_PORT or expose it as a Terraform output."
fi

if [[ ! "${APP_PORT}" =~ ^[0-9]{1,5}$ ]]; then
  die "Application port must be numeric: ${APP_PORT}"
fi

APP_PORT="$((10#${APP_PORT}))"
if ((APP_PORT < 1 || APP_PORT > 65535 || APP_PORT == 22)); then
  die "Application port is outside the allowed range or uses administrative port 22."
fi

if [[ -z "${TARGET_HOST}" ]]; then
  TARGET_HOST="$(
    jq -r '
      [.PublicIpAddress, .PublicDnsName, .PrivateIpAddress]
      | map(select(type == "string" and length > 0))
      | first // empty
    ' <<<"${INSTANCE_JSON}"
  )"
fi

if [[ -z "${TARGET_HOST}" ]]; then
  die "The instance has no reachable address. Set TARGET_HOST to an address reachable from this runner."
fi

if [[ ! "${TARGET_HOST}" =~ ^[A-Za-z0-9][A-Za-z0-9.:-]*$ ]]; then
  die "TARGET_HOST contains unsupported characters: ${TARGET_HOST}"
fi

log "Checking TCP connectivity to ${TARGET_HOST}:${APP_PORT}"
if nc -z -w "${TCP_TIMEOUT_SECONDS}" "${TARGET_HOST}" "${APP_PORT}" >/dev/null 2>&1; then
  log "TCP connection succeeded for ${TARGET_HOST}:${APP_PORT}"
else
  die "Could not establish a TCP connection to ${TARGET_HOST}:${APP_PORT}. Check ingress CIDRs, routing and the application listener."
fi

log "Health check completed successfully for instance ${INSTANCE_ID}"

// === ARCHIVO: main.tf ===
# La raiz compone el modulo del servicio sin declarar recursos de red o computo.
locals {
  service_name = "notifications"

  common_tags = {
    Project     = var.service_config.project
    Environment = var.service_config.environment
    Service     = local.service_name
    ManagedBy   = "terraform"
  }
}

module "notifications" {
  source = "./modules/notifications"

  project                = var.service_config.project
  environment            = var.service_config.environment
  vpc_cidr               = var.service_config.vpc_cidr
  subnet_cidr            = var.service_config.subnet_cidr
  availability_zone      = var.service_config.availability_zone
  app_port               = var.service_config.app_port
  ingress_cidr           = var.service_config.ingress_cidr
  instance_type          = var.service_config.instance_type
  ami_id                 = var.service_config.ami_id
  route_destination_cidr = var.service_config.route_destination_cidr
}

// === ARCHIVO: outputs.tf ===
output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones."
  value       = module.notifications.vpc_id
}

output "subnet_id" {
  description = "Identificador de la subred publica del servicio."
  value       = module.notifications.subnet_id
}

output "public_subnet_id" {
  description = "Identificador de la subred publica asociada a la tabla de rutas."
  value       = module.notifications.public_subnet_id
}

output "security_group_id" {
  description = "Identificador del security group que protege la instancia."
  value       = module.notifications.security_group_id
}

output "instance_id" {
  description = "Identificador de la instancia EC2 de notificaciones."
  value       = module.notifications.instance_id
}

output "instance_public_ip" {
  description = "Direccion IP publica asignada a la instancia, si esta disponible."
  value       = module.notifications.instance_public_ip
}

output "public_ip" {
  description = "Alias de la IP publica para consumidores del modulo raiz."
  value       = module.notifications.public_ip
}

output "internet_gateway_id" {
  description = "Identificador de la internet gateway asociada a la VPC."
  value       = module.notifications.internet_gateway_id
}

output "notifications_vpc_id" {
  description = "Identificador de VPC con nombre calificado para consumo entre stacks."
  value       = module.notifications.vpc_id
}

output "notifications_subnet_id" {
  description = "Identificador de subred con nombre calificado para consumo entre stacks."
  value       = module.notifications.subnet_id
}

output "notifications_security_group_id" {
  description = "Security group del servicio con nombre calificado para integraciones."
  value       = module.notifications.security_group_id
}

output "notifications_instance_id" {
  description = "Instancia del servicio con nombre calificado para validaciones externas."
  value       = module.notifications.instance_id
}

output "notifications_instance_public_ip" {
  description = "IP publica de la instancia para verificaciones posteriores al despliegue."
  value       = module.notifications.instance_public_ip
}

output "notifications_internet_gateway_id" {
  description = "Internet gateway del servicio para consumidores que validan conectividad."
  value       = module.notifications.internet_gateway_id
}

output "service_tags" {
  description = "Etiquetas comunes que identifican el proyecto, ambiente y servicio."
  value       = local.common_tags
}

output "aws_region" {
  description = "Region declarada para el despliegue del servicio."
  value       = var.aws_region
}
```
