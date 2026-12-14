# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de Infraestructura con Terraform**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL / Terraform con provider hashicorp/aws |
| Patron arquitectonico | IaC modular: un modulo reutilizable del servicio de notificaciones (red, seguridad y computo) compuesto desde la raiz con tfvars por entorno; cada recurso en su propio archivo y dependencias de red inyectables por variables para pruebas aisladas con proveedor simulado |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración Inicial**: Configuración base de Terraform y módulo de red con una VPC implementada en su propio archivo, acompañada de pruebas de validación y plan.
- **Fase 2 — Definición de la Infraestructura**: Archivos de configuración de Terraform que definen la infraestructura de red y computo para el servicio de notificaciones.
- **Fase 3 — Despliegue y Validación**: Topología completa con salida a Internet y asociación de enrutamiento, verificada mediante pruebas automatizadas y lista para aplicarse en una cuenta AWS sandbox.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/notifications/vpc.tf` — La pieza p1 (Diseño de red base con validaciones, DNS y etiquetado consistente, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/subnet_public.tf` — La pieza p2 (Segmentación de red y parametrización de subredes públicas, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/security_group.tf` — La pieza p3 (Diseño de controles de red con mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/instance.tf` — La pieza p4 (Definición de cómputo integrable con red y controles de seguridad, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/internet_gateway.tf` — La pieza p5 (Composición de conectividad externa y validación de dependencias, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/notifications/route_table_public.tf` — La pieza p6 (Enrutamiento público y cierre verificable de la topología, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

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

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (20)

- `versions.tf`
- `providers.tf`
- `variables.tf`
- `modules/notifications/variables.tf`
- `modules/notifications/vpc.tf`
- `modules/notifications/subnet_public.tf`
- `modules/notifications/security_group.tf`
- `modules/notifications/instance.tf`
- `modules/notifications/internet_gateway.tf`
- `modules/notifications/route_table_public.tf`
- `tests/acceptance/f1.tftest.hcl`
- `tests/acceptance/f2.tftest.hcl`
- `tests/acceptance/f3.tftest.hcl`
- `modules/notifications/outputs.tf`
- `environments/dev/terraform.tfvars`
- `environments/prod/terraform.tfvars`
- `scripts/validate.sh`
- `scripts/healthcheck.sh`
- `main.tf`
- `outputs.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `.` (ausente)
- `modules` (presente)
- `modules/notifications` (presente)
- `environments` (presente)
- `environments/dev` (presente)
- `environments/prod` (presente)
- `scripts` (presente)
- `.github` (ausente)
- `.github/workflows` (ausente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **IaC modular: un modulo reutilizable del servicio de notificaciones (red, seguridad y computo) compuesto desde la raiz con tfvars por entorno; cada recurso en su propio archivo y dependencias de red inyectables por variables para pruebas aisladas con proveedor simulado**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform (corrida e2e c1-3)
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
