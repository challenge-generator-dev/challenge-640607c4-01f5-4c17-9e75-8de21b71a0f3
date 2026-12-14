# Aprovisionamiento de Infraestructura con Terraform

El objetivo de este reto es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform. El servicio de notificaciones es un componente clave en la arquitectura del sistema, responsable de enviar notificaciones a los usuarios. La infraestructura debe ser versionada y desplegada en AWS.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform con provider hashicorp/aws
- **Version:** Terraform 1.9 / AWS Provider 5.x

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración Inicial

**Objetivo:** Configurar el entorno de Terraform y definir la estructura básica del proyecto.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Mantener como soporte la estructura del proyecto, las restricciones de versión y la configuración del proveedor; no convertir providers, backends ni comandos en piezas.
- Implementar p1 como el recurso aws_vpc.notifications en modules/network/vpc.tf, con sus variables de entrada y validaciones.
- Comprobar la configuración con formato, validación y pruebas de plan usando un proveedor AWS simulado, sin requerir credenciales reales.

**Entregable:** Configuración base de Terraform y módulo de red con una VPC implementada en su propio archivo, acompañada de pruebas de validación y plan.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de variables en Terraform para parametrizar la configuración.
- Organización de la estructura de directorios en Terraform.

</details>

### Fase 2: Definición de la Infraestructura

**Objetivo:** Definir los recursos de red y computo necesarios para el servicio de notificaciones.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Definir los recursos de red (VPC, subredes, grupos de seguridad) necesarios para el servicio de notificaciones.
- Definir los recursos de computo (instancias EC2) necesarios para el servicio de notificaciones.

**Entregable:** Archivos de configuración de Terraform que definen la infraestructura de red y computo para el servicio de notificaciones.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de módulos en Terraform para reutilizar configuraciones.
- Configuración de recursos de red y computo en AWS.

</details>

### Fase 3: Despliegue y Validación

**Objetivo:** Desplegar la infraestructura definida y validar su funcionamiento.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Reanclar el despliegue a las piezas p5 y p6, implementadas cada una en su propio archivo dentro del módulo de red.
- Componer la internet gateway, la tabla de rutas, la subred, el security group y la instancia sin crear piezas para terraform init, plan o apply.
- Ejecutar la aceptación con un proveedor AWS simulado; cuando exista una cuenta sandbox, aplicar la misma configuración sin cambios y conservar la evidencia del despliegue.
- Hacer que los fallos de dependencias o entradas inválidas detengan la validación sin presentar la infraestructura como desplegada.

**Entregable:** Topología completa con salida a Internet y asociación de enrutamiento, verificada mediante pruebas automatizadas y lista para aplicarse en una cuenta AWS sandbox.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de comandos de Terraform para desplegar y destruir infraestructura.
- Herramientas de AWS para validar el funcionamiento de los recursos desplegados.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y para qué se utiliza en este contexto?
- **paraQueSirve**: ¿Para qué sirve versionar la infraestructura del servicio de notificaciones?
- **comoSeUsa**: ¿Cómo se utiliza Terraform para definir y desplegar la infraestructura en AWS?

## Criterios de Evaluacion

- Configuración inicial del entorno de Terraform.
- Definición de la infraestructura de red y computo en Terraform.
- Despliegue y validación de la infraestructura en AWS.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial | Diseño de red base con validaciones, DNS y etiquetado consistente | `modules/notifications/vpc.tf:aws_vpc.notifications` | La configuración declara restricciones de versión para Terraform y AWS y supera la validación sin credenciales.; El plan contiene una VPC con el CIDR, la configuración DNS y las etiquetas del servicio de notificaciones.; Un CIDR malformado, un prefijo sin capacidad suficiente y un entorno vacío se rechazan antes del apply. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Definición de la Infraestructura | Segmentación de red y parametrización de subredes públicas | `modules/notifications/subnet_public.tf:aws_subnet.public` | El plan compone una subred pública, un security group restringido al puerto de aplicación y una instancia asociada a ambos.; La composición reutiliza la VPC de f1 mediante entradas y referencias, sin duplicar recursos ni trasladar lógica de red a la instancia.; Un CIDR de subred inválido, un puerto fuera de rango o un tipo de instancia no permitido impiden obtener un plan válido. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la Infraestructura | Diseño de controles de red con mínimo privilegio | `modules/notifications/security_group.tf:aws_security_group.notifications` | El plan compone una subred pública, un security group restringido al puerto de aplicación y una instancia asociada a ambos.; La composición reutiliza la VPC de f1 mediante entradas y referencias, sin duplicar recursos ni trasladar lógica de red a la instancia.; Un CIDR de subred inválido, un puerto fuera de rango o un tipo de instancia no permitido impiden obtener un plan válido. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la Infraestructura | Definición de cómputo integrable con red y controles de seguridad | `modules/notifications/instance.tf:aws_instance.notifications` | El plan compone una subred pública, un security group restringido al puerto de aplicación y una instancia asociada a ambos.; La composición reutiliza la VPC de f1 mediante entradas y referencias, sin duplicar recursos ni trasladar lógica de red a la instancia.; Un CIDR de subred inválido, un puerto fuera de rango o un tipo de instancia no permitido impiden obtener un plan válido. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Despliegue y Validación | Composición de conectividad externa y validación de dependencias | `modules/notifications/internet_gateway.tf:aws_internet_gateway.notifications` | La configuración completa adjunta la internet gateway a la VPC y define una tabla de rutas con ruta predeterminada y asociación a la subred pública.; Las pruebas de composición se ejecutan sin credenciales AWS y comprueban conjuntamente red, seguridad y cómputo.; Una VPC o subred no indicada, o un destino de ruta inválido, produce un fallo observable y no una topología parcial presentada como exitosa.; La misma configuración puede aplicarse en un sandbox AWS sin modificaciones para materializar el despliegue. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Despliegue y Validación | Enrutamiento público y cierre verificable de la topología | `modules/notifications/route_table_public.tf:aws_route_table.public` | La configuración completa adjunta la internet gateway a la VPC y define una tabla de rutas con ruta predeterminada y asociación a la subred pública.; Las pruebas de composición se ejecutan sin credenciales AWS y comprueban conjuntamente red, seguridad y cómputo.; Una VPC o subred no indicada, o un destino de ruta inválido, produce un fallo observable y no una topología parcial presentada como exitosa.; La misma configuración puede aplicarse en un sandbox AWS sin modificaciones para materializar el despliegue. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

Ejecuta este comando; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar codigo:

```bash
terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
