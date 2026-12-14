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

- `modules/network/vpc/vpc.tf` — La pieza p2 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/service/subnet.tf` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/service/security_group.tf` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/compute/instance.tf` — La pieza p5 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/validation/instance_validation.tf` — La pieza p6 (fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform -chdir=modules/network/service init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/validation validate && terraform -chdir=modules/network/service validate && terraform -chdir=modules/network/vpc validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e c2-1)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de infraestructura con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 2: Definición de la infraestructura — objetivo: Definir la red y el computo necesarios para el servicio de notificaciones. — entregable (NO resolver): Archivo de configuración de Terraform con la red y el computo definidos.
- Fase 3: Despliegue y validación — objetivo: Desplegar la infraestructura definida y validar su funcionamiento. — entregable (NO resolver): Configuración versionada y evidencia de una corrida e2e que aprovisiona la infraestructura y utiliza data.aws_instance.notification_service_validation para comprobar el estado y la red de la instancia.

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
# Entradas del entorno raiz. Los valores concretos del ambiente se fijan en
# environments/test/terraform.tfvars; aqui solo se documentan los defaults.

variable "project_name" {
  type        = string
  description = "Nombre corto del proyecto, usado como prefijo logico de los recursos."
  default     = "notificaciones"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}[a-z0-9]$", var.project_name))
    error_message = "project_name debe tener entre 4 y 32 caracteres: minusculas, numeros o guiones, comenzando con una letra."
  }
}

variable "environment" {
  type        = string
  description = "Nombre del ambiente de despliegue. Este blueprint se entrega para pruebas."
  default     = "test"

  validation {
    condition     = contains(["dev", "test", "staging"], var.environment)
    error_message = "environment debe ser uno de: dev, test o staging."
  }
}

variable "vpc_cidr" {
  type        = string
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio."
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR IPv4 valido, por ejemplo 10.0.0.0/16."
  }
}

variable "subnet_cidr" {
  type        = string
  description = "Bloque CIDR de la subred privada donde se ejecuta el servicio."
  default     = "10.0.1.0/24"

  validation {
    condition     = can(cidrhost(var.subnet_cidr, 0))
    error_message = "subnet_cidr debe ser un bloque CIDR IPv4 valido."
  }
}

variable "availability_zone" {
  type        = string
  description = "Zona de disponibilidad de la region configurada en el proveedor para la subred."
  default     = "us-east-1a"

  validation {
    condition     = can(regex("^[a-z0-9-]+[a-z]$", var.availability_zone))
    error_message = "availability_zone debe tener el formato de una zona de AWS, por ejemplo us-east-1a."
  }
}

variable "service_port" {
  type        = number
  description = "Puerto TCP en el que el servicio de notificaciones acepta conexiones internas."
  default     = 8080

  validation {
    condition     = var.service_port >= 1 && var.service_port <= 65535 && floor(var.service_port) == var.service_port
    error_message = "service_port debe ser un entero entre 1 y 65535."
  }
}

variable "allowed_ingress_cidrs" {
  type        = list(string)
  description = "Origenes autorizados para alcanzar service_port. Debe revisarse si se cambia vpc_cidr."
  default     = ["10.0.0.0/16"]

  validation {
    condition = length(var.allowed_ingress_cidrs) > 0 && alltrue([
      for cidr in var.allowed_ingress_cidrs : can(cidrhost(cidr, 0))
    ])
    error_message = "allowed_ingress_cidrs debe contener al menos un bloque CIDR IPv4 valido."
  }
}

variable "instance_type" {
  type        = string
  description = "Tipo de instancia EC2 para el entorno de pruebas."
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener el formato familia.tamano, por ejemplo t3.micro."
  }
}

variable "ami_id" {
  type        = string
  description = "AMI explicita opcional. Si es null, el modulo raiz resuelve la AMI vigente del sistema operativo soportado."
  default     = null

  validation {
    condition     = var.ami_id == null ? true : can(regex("^ami-[a-z0-9]+$", var.ami_id))
    error_message = "ami_id debe ser null o un identificador con formato ami-xxxxxxxx."
  }
}

variable "root_volume_size" {
  type        = number
  description = "Tamano en GiB del volumen raiz cifrado de la instancia."
  default     = 20

  validation {
    condition     = var.root_volume_size >= 8 && var.root_volume_size <= 200 && floor(var.root_volume_size) == var.root_volume_size
    error_message = "root_volume_size debe ser un entero entre 8 y 200 GiB."
  }
}

variable "tags" {
  type        = map(string)
  description = "Etiquetas adicionales del ambiente que se combinan con las etiquetas comunes del proyecto."
  default     = {}

  validation {
    condition = alltrue([
      for key, value in var.tags :
      can(trimspace(key)) && can(trimspace(value)) && length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las claves y los valores de tags deben ser cadenas no vacias."
  }
}

// === ARCHIVO: modules/identity/outputs.tf ===
# Salidas de solo lectura de la identidad con la que el proveedor se autentico.
# No se persiste ninguna credencial: los valores provienen de STS en cada plan.

output "account_id" {
  description = "Identificador de la cuenta de AWS que recibe el despliegue. Se expone para auditoria y composicion, nunca se solicita como entrada."
  value       = data.aws_caller_identity.current.account_id
}

output "arn" {
  description = "ARN completo del principal IAM o rol asumido que Terraform utiliza para operar."
  value       = data.aws_caller_identity.current.arn
}

output "user_id" {
  description = "Identificador unico del principal devuelto por STS, util para correlacionar el despliegue con los registros de auditoria."
  value       = data.aws_caller_identity.current.user_id
}

// === ARCHIVO: modules/network/vpc/variables.tf ===
# Entradas del modulo de VPC. El direccionamiento llega por composicion desde
# la raiz; el modulo no fija CIDR, region, zona ni identificadores de cuenta.

variable "cidr_block" {
  type        = string
  description = "Bloque CIDR IPv4 de la VPC. Tiene prioridad sobre vpc_cidr cuando se suministran ambos."
  default     = null

  validation {
    condition     = var.cidr_block == null ? true : can(cidrhost(var.cidr_block, 0))
    error_message = "cidr_block debe ser null o un bloque CIDR IPv4 valido."
  }
}

variable "vpc_cidr" {
  type        = string
  description = "Nombre alternativo del bloque CIDR, conservado para composiciones que nombran la entrada como la VPC."
  default     = null

  validation {
    condition     = var.vpc_cidr == null ? true : can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser null o un bloque CIDR IPv4 valido."
  }
}

variable "project_name" {
  type        = string
  description = "Nombre del proyecto usado para construir la etiqueta Name cuando no se entrega un nombre explicito."
  default     = "notificaciones"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "project_name no puede estar vacio."
  }
}

variable "environment" {
  type        = string
  description = "Ambiente que se incorpora a las etiquetas comunes de la VPC."
  default     = "test"

  validation {
    condition     = length(trimspace(var.environment)) > 0
    error_message = "environment no puede estar vacio."
  }
}

variable "name" {
  type        = string
  description = "Nombre completo opcional para la etiqueta Name. Si se omite, se compone con proyecto y ambiente."
  default     = null
}

variable "common_tags" {
  type        = map(string)
  description = "Etiquetas comunes suministradas por el llamador. Esta es la unica entrada comun de etiquetas del modulo."
  default     = {}

  validation {
    condition = alltrue([
      for key, value in var.common_tags :
      can(trimspace(key)) && can(trimspace(value)) && length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "common_tags solo admite claves y valores no vacios."
  }
}

variable "tags" {
  type        = map(string)
  description = "Etiquetas adicionales especificas de la VPC; se combinan con common_tags y la etiqueta Name."
  default     = {}

  validation {
    condition = alltrue([
      for key, value in var.tags :
      can(trimspace(key)) && can(trimspace(value)) && length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "tags solo admite claves y valores no vacios."
  }
}

variable "enable_dns_support" {
  type        = bool
  description = "Indica si la VPC mantiene habilitada la resolucion DNS proporcionada por AWS."
  default     = true
}

variable "enable_dns_hostnames" {
  type        = string
  description = "Valor deseado para los nombres DNS de las interfaces. Se declara como entrada para que la practica decida su configuracion final."
  default     = "true"

  validation {
    condition     = contains(["true", "false"], var.enable_dns_hostnames)
    error_message = "enable_dns_hostnames debe expresarse como la cadena true o false."
  }
}

variable "instance_tenancy" {
  type        = string
  description = "Modalidad de tenancy de las instancias lanzadas en la VPC."
  default     = "default"

  validation {
    condition     = contains(["default", "dedicated"], var.instance_tenancy)
    error_message = "instance_tenancy debe ser default o dedicated."
  }
}

locals {
  resolved_cidr_block = coalesce(var.cidr_block, var.vpc_cidr)
  vpc_name            = var.name != null && trimspace(var.name) != "" ? var.name : "${var.project_name}-${var.environment}-vpc"
  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    },
    var.common_tags,
    var.tags,
    {
      Name = local.vpc_name
    }
  )
}

// === ARCHIVO: modules/network/vpc/vpc.tf ===
# Definición de la VPC del servicio de notificaciones.
#
# Este módulo es el dueño de la VPC. La lógica de subred y de la fuente de
# datos de la instancia vive en sus propios módulos y se consume por composición.
#
# TODO(reto): completa la definición de la VPC del servicio de notificaciones.
# Configura las propiedades de red, DNS, tenancy y etiquetado usando las
# variables y locals de este módulo. Debe quedar como una VPC real con
# enable_dns_support, enable_dns_hostnames, instance_tenancy, cidr_block y tags.
resource "aws_vpc" "this" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/network/vpc/outputs.tf ===
# Contrato de salida de la VPC. Los modulos consumidores usan estos valores en
# lugar de reconstruir identificadores o repetir el bloque CIDR.

output "vpc_id" {
  description = "Identificador de la VPC que deben recibir la subred y el grupo de seguridad del servicio."
  value       = aws_vpc.this.id
}

output "id" {
  description = "Alias corto del identificador de la VPC para composiciones que siguen la convencion de salida id."
  value       = aws_vpc.this.id
}

output "cidr_block" {
  description = "Bloque CIDR IPv4 efectivamente configurado en la VPC."
  value       = aws_vpc.this.cidr_block
}

output "vpc_cidr_block" {
  description = "Bloque CIDR de la VPC con nombre explicito para las reglas de seguridad del servicio."
  value       = aws_vpc.this.cidr_block
}

output "vpc_cidr" {
  description = "Alias del bloque CIDR para consumidores que nombran la entrada de red como vpc_cidr."
  value       = aws_vpc.this.cidr_block
}

// === ARCHIVO: modules/network/service/subnet.tf ===
variable "notification_vpc_cidr" {
  description = "CIDR IPv4 de la VPC del servicio. Si no se indica, se utiliza el rango interno autorizado."
  type        = string
  default     = null

  validation {
    condition = var.notification_vpc_cidr == null || try(
      cidrhost(var.notification_vpc_cidr, 0) == split("/", var.notification_vpc_cidr)[0],
      false
    )
    error_message = "El CIDR de la VPC debe ser una direccion de red IPv4 valida en notacion CIDR."
  }
}

variable "notification_ami_id" {
  description = "AMI explicita para la instancia. Si es nula, se resuelve la imagen Amazon Linux vigente."
  type        = string
  default     = null

  validation {
    condition = var.notification_ami_id == null || can(
      regex("^ami-[0-9a-f]{8,17}$", var.notification_ami_id)
    )
    error_message = "La AMI debe tener el formato ami- seguido de entre 8 y 17 caracteres hexadecimales."
  }
}

variable "notification_instance_type" {
  description = "Tipo de instancia EC2 que se aprovisionara para el servicio."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z0-9-]+\\.[a-z0-9-]+$", var.notification_instance_type))
    error_message = "El tipo de instancia debe tener el formato familia.tamano, por ejemplo t3.micro."
  }
}

variable "notification_root_volume_size" {
  description = "Tamano en GiB del volumen raiz cifrado de la instancia."
  type        = number
  default     = 20

  validation {
    condition     = var.notification_root_volume_size >= 8 && var.notification_root_volume_size <= 1024
    error_message = "El volumen raiz debe tener entre 8 y 1024 GiB."
  }
}

locals {
  vpc_cidr_block = coalesce(var.notification_vpc_cidr, var.network_allowed_ingress_cidr)
  service_vpc_id = coalesce(var.service_vpc_id, aws_vpc.notifications.id)
  service_name   = coalesce(var.network_service_name, "notificaciones")
  service_tags   = var.network_service_tags

  vpc_prefix_length = try(
    tonumber(element(split("/", local.vpc_cidr_block), 1)),
    -1
  )

  subnet_prefix_length = try(
    tonumber(element(split("/", var.network_subnet_cidr), 1)),
    -1
  )

  vpc_ip_number = try(
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[0]) * 16777216 +
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[1]) * 65536 +
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[2]) * 256 +
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[3]),
    -1
  )

  subnet_ip_number = try(
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[0]) * 16777216 +
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[1]) * 65536 +
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[2]) * 256 +
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[3]),
    -1
  )

  subnet_is_network_address = try(
    cidrhost(var.network_subnet_cidr, 0) == split("/", var.network_subnet_cidr)[0],
    false
  )

  subnet_within_vpc = try(
    local.vpc_ip_number >= 0 &&
    local.subnet_ip_number >= 0 &&
    local.vpc_prefix_length >= 0 &&
    local.vpc_prefix_length < 32 &&
    local.subnet_prefix_length > local.vpc_prefix_length &&
    local.subnet_prefix_length <= 32 &&
    floor(local.subnet_ip_number / pow(2, 32 - local.vpc_prefix_length)) ==
      floor(local.vpc_ip_number / pow(2, 32 - local.vpc_prefix_length)),
    false
  )

  resolved_ami_id = var.notification_ami_id == null ? (
    data.aws_ami.notification_service[0].id
    ) : (
    data.aws_ami.notification_service_by_id[0].id
  )
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}

resource "aws_subnet" "notifications" {
  # TODO(reto): implementa este bloque
}

check "network_addressing" {
  assert {
    condition     = local.subnet_is_network_address && local.subnet_within_vpc
    error_message = "El CIDR de la subred debe ser una red valida contenida en el CIDR de la VPC."
  }
}

data "aws_ami" "notification_service" {
  count = var.notification_ami_id == null ? 1 : 0

  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

data "aws_ami" "notification_service_by_id" {
  count = var.notification_ami_id == null ? 0 : 1

  most_recent = true

  filter {
    name   = "image-id"
    values = [var.notification_ami_id]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

check "notification_ami" {
  assert {
    condition = var.notification_ami_id == null || try(
      data.aws_ami.notification_service_by_id[0].id == var.notification_ami_id,
      false
    )
    error_message = "La AMI indicada no existe o no esta disponible en la cuenta y region configuradas."
  }
}

resource "aws_instance" "notification_service" {
  # TODO(reto): implementa este bloque
}

data "aws_instance" "notification_service_validation" {
  # TODO(reto): implementa este bloque
}

check "notification_service_validation" {
  assert {
    condition = try(
      data.aws_instance.notification_service_validation.instance_state == "running",
      false
    )
    error_message = "La instancia del servicio no se encuentra en estado running."
  }

  assert {
    condition = try(
      data.aws_instance.notification_service_validation.subnet_id == aws_subnet.notifications.id,
      false
    )
    error_message = "La instancia no esta asociada a la subred esperada."
  }

  assert {
    condition = try(
      contains(
        data.aws_instance.notification_service_validation.vpc_security_group_ids,
        aws_security_group.notifications.id
      ),
      false
    )
    error_message = "La instancia no esta asociada al grupo de seguridad esperado."
  }
}

// === ARCHIVO: modules/network/service/security_group.tf ===
variable "notification_service_port" {
  description = "Puerto TCP en el que el servicio de notificaciones acepta trafico autorizado."
  type        = number
  default     = 443

  validation {
    condition     = var.notification_service_port >= 1 && var.notification_service_port <= 65535
    error_message = "El puerto del servicio debe estar entre 1 y 65535."
  }
}

locals {
  service_port = var.notification_service_port
}

resource "aws_security_group" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/identity/caller_identity.tf ===
# Identidad real de la cuenta con la que Terraform opera en cada plan.
#
# Es una fuente de datos de solo lectura: no declara recursos administrados,
# no recibe credenciales y no fija account_id, arn ni user_id. El AWS Provider
# resuelve la cadena estandar (AWS_PROFILE, rol o variables de entorno) y
# consulta STS GetCallerIdentity; si STS responde AuthFailure o AccessDenied,
# el error se propaga y no existe una identidad de respaldo en el codigo.
data "aws_caller_identity" "current" {}

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {
  mock_data "aws_ami" {
    defaults = {
      id           = "ami-0123456789abcdef0"
      name         = "amzn2-ami-test"
      architecture = "x86_64"
      state        = "available"
    }
  }

  mock_data "aws_instance" {
    defaults = {
      id                      = "i-0123456789abcdef0"
      instance_state          = "running"
      subnet_id               = "subnet-0123456789abcdef0"
      vpc_security_group_ids  = ["sg-0123456789abcdef0"]
    }
  }

  mock_resource "aws_vpc" {
    defaults = {
      id = "vpc-0123456789abcdef0"
    }
  }

  mock_resource "aws_subnet" {
    defaults = {
      id = "subnet-0123456789abcdef0"
    }
  }

  mock_resource "aws_security_group" {
    defaults = {
      id = "sg-0123456789abcdef0"
    }
  }

  mock_resource "aws_instance" {
    defaults = {
      id = "i-0123456789abcdef0"
    }
  }
}

variables {
  service_vpc_id               = "vpc-0123456789abcdef0"
  network_service_name         = "notificaciones"
  network_subnet_cidr          = "10.20.1.0/24"
  network_availability_zone    = "us-east-1a"
  network_service_tags = {
    servicio = "notificaciones"
    entorno  = "test"
  }
  network_allowed_ingress_cidr = "10.20.0.0/16"

  notification_vpc_cidr        = "10.20.0.0/16"
  notification_service_port    = 443
  notification_ami_id          = "ami-0123456789abcdef0"
  notification_instance_type   = "t3.micro"
}

run "vpc-valida" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe usar el CIDR recibido por entrada."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support && aws_vpc.notifications.enable_dns_hostnames
    error_message = "La VPC debe habilitar el soporte y los nombres DNS."
  }

  assert {
    condition = aws_vpc.notifications.tags == {
      servicio = "notificaciones"
      entorno  = "test"
    }
    error_message = "La VPC debe conservar exactamente las etiquetas recibidas."
  }
}

run "vpc-cidr-invalido" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    notification_vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [
    var.notification_vpc_cidr
  ]
}

run "subred-valida" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_subnet.notifications.vpc_id == "vpc-0123456789abcdef0"
    error_message = "La subred debe asociarse a la VPC recibida."
  }

  assert {
    condition     = aws_subnet.notifications.cidr_block == "10.20.1.0/24"
    error_message = "La subred debe usar el CIDR independiente recibido."
  }

  assert {
    condition     = aws_subnet.notifications.availability_zone == "us-east-1a"
    error_message = "La subred debe ubicarse en la zona de disponibilidad recibida."
  }
}

run "subred-fuera-de-la-vpc" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    network_subnet_cidr = "10.30.0.0/24"
  }

  expect_failures = [
    check.network_addressing
  ]
}

run "sg-minimo-privilegio" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_security_group.notifications.vpc_id == "vpc-0123456789abcdef0"
    error_message = "El grupo de seguridad debe crearse dentro de la VPC recibida."
  }

  assert {
    condition = length(aws_security_group.notifications.ingress) == 1 &&
      one(aws_security_group.notifications.ingress).protocol == "tcp" &&
      one(aws_security_group.notifications.ingress).from_port == 443 &&
      one(aws_security_group.notifications.ingress).to_port == 443 &&
      length(one(aws_security_group.notifications.ingress).cidr_blocks) == 1 &&
      contains(tolist(one(aws_security_group.notifications.ingress).cidr_blocks), "10.20.0.0/16") &&
      !contains(tolist(one(aws_security_group.notifications.ingress).cidr_blocks), "0.0.0.0/0")
    error_message = "El grupo debe permitir unicamente TCP 443 desde el CIDR autorizado, sin origenes irrestrictos."
  }
}

run "sg-puerto-invalido" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    notification_service_port = 70000
  }

  expect_failures = [
    var.notification_service_port
  ]
}

run "instancia-conectada" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_instance.notification_service.ami == "ami-0123456789abcdef0"
    error_message = "La instancia debe usar la AMI recibida."
  }

  assert {
    condition     = aws_instance.notification_service.instance_type == "t3.micro"
    error_message = "La instancia debe usar el tipo recibido."
  }

  assert {
    condition     = aws_instance.notification_service.subnet_id == "subnet-0123456789abcdef0"
    error_message = "La instancia debe asociarse a la subred del modulo."
  }

  assert {
    condition = length(aws_instance.notification_service.vpc_security_group_ids) == 1 &&
      one(aws_instance.notification_service.vpc_security_group_ids) == "sg-0123456789abcdef0"
    error_message = "La instancia debe asociarse exclusivamente al grupo de seguridad del modulo."
  }
}

run "instancia-ami-inexistente" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    notification_ami_id = "ami-00000000"
  }

  expect_failures = [
    check.notification_ami
  ]
}

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
# Pruebas de aceptacion de la fase f3.
# Ejercitan la fuente de datos de validacion del modulo de red del servicio
# usando un proveedor AWS simulado: sin red, sin credenciales y sin apply.

mock_provider "aws" {
  mock_data "aws_instance" {
    defaults = {
      instance_state         = "running"
      subnet_id              = "subnet-esperada"
      vpc_security_group_ids = ["sg-esperado"]
    }
  }
}

run "validacion-instancia-operativa" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-0123456789abcdef0"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  assert {
    condition     = data.aws_instance.notification_service_validation.instance_state == "running"
    error_message = "La instancia leida debe estar en estado running para dar por valida la infraestructura."
  }

  assert {
    condition     = data.aws_instance.notification_service_validation.subnet_id == "subnet-esperada"
    error_message = "La subred observada debe coincidir exactamente con la subred esperada."
  }

  assert {
    condition     = contains(data.aws_instance.notification_service_validation.vpc_security_group_ids, "sg-esperado")
    error_message = "El grupo de seguridad observado debe coincidir con el grupo esperado."
  }
}

run "validacion-instancia-inexistente" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-00000000000000000"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  # El doble simula una lectura sin resultado: no hay instancia utilizable
  # para el identificador entregado y la validacion debe fallar.
  override_data {
    target = data.aws_instance.notification_service_validation
    values = {
      instance_state         = ""
      subnet_id              = ""
      vpc_security_group_ids = []
    }
  }

  expect_failures = [
    data.aws_instance.notification_service_validation,
  ]
}

run "validacion-instancia-detenida" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-0123456789abcdef0"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  # La instancia existe y sus asociaciones de red son correctas, pero su
  # estado observado es stopped: la validacion debe rechazarla.
  override_data {
    target = data.aws_instance.notification_service_validation
    values = {
      instance_state         = "stopped"
      subnet_id              = "subnet-esperada"
      vpc_security_group_ids = ["sg-esperado"]
    }
  }

  expect_failures = [
    data.aws_instance.notification_service_validation,
  ]
}

run "validacion-red-distinta" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-0123456789abcdef0"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  # La instancia esta running, pero quedo asociada a otra subred y a otro
  # grupo de seguridad: la comparacion de red debe fallar.
  override_data {
    target = data.aws_instance.notification_service_validation
    values = {
      instance_state         = "running"
      subnet_id              = "subnet-ajena"
      vpc_security_group_ids = ["sg-ajeno"]
    }
  }

  expect_failures = [
    data.aws_instance.notification_service_validation,
  ]
}

// === ARCHIVO: modules/network/service/variables.tf ===
# Entradas del módulo de red del servicio de notificaciones.
# El módulo no incorpora valores de cuenta, AMI ni CIDR de red: la composición
# raíz entrega cada valor y aquí solo se declara su contrato y validación.

variable "project_name" {
  description = "Nombre corto del proyecto usado para nombrar y etiquetar los recursos del servicio."
  type        = string
  default     = "notificaciones"

  validation {
    condition     = length(var.project_name) >= 3 && length(var.project_name) <= 32 && can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "project_name debe tener entre 3 y 32 caracteres y solo puede contener minúsculas, números y guiones."
  }
}

variable "environment" {
  description = "Ambiente de despliegue al que pertenecen los recursos; se propaga como etiqueta común."
  type        = string
  default     = "test"

  validation {
    condition     = contains(["dev", "test", "stage", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, test, stage o prod."
  }
}

variable "subnet_cidr" {
  description = "Bloque CIDR independiente de la subred del servicio. Debe ser válido y estar contenido en el CIDR de la VPC recibido por la composición."
  type        = string
  default     = null

  validation {
    condition     = var.subnet_cidr == null ? true : can(cidrhost(var.subnet_cidr, 0))
    error_message = "subnet_cidr debe ser un bloque CIDR válido, por ejemplo 10.0.1.0/24."
  }
}

variable "availability_zone" {
  description = "Zona de disponibilidad donde se crea la subred del servicio. Se recibe por entrada para no fijar topología dentro del módulo."
  type        = string
  default     = null

  validation {
    condition     = var.availability_zone == null ? true : can(regex("^[a-z]{2}(-[a-z]+)+-[0-9][a-z]$", var.availability_zone))
    error_message = "availability_zone debe tener el formato de una zona de AWS, por ejemplo us-east-1a."
  }
}

variable "enable_dns_support" {
  description = "Habilita la resolución DNS dentro de la VPC para que el servicio pueda resolver nombres internos y de AWS."
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Habilita nombres DNS para las interfaces de red de la VPC; se mantiene activo junto con el soporte DNS."
  type        = bool
  default     = true
}

variable "map_public_ip_on_launch" {
  description = "Controla si las interfaces de la subred reciben IP pública automáticamente. El valor por defecto mantiene el servicio sin exposición pública directa."
  type        = bool
  default     = false
}

variable "allowed_ingress_cidrs" {
  description = "Orígenes CIDR autorizados a alcanzar el puerto del servicio. La lista vacía aplica denegación por omisión; nunca se admite 0.0.0.0/0."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for cidr in var.allowed_ingress_cidrs : can(cidrhost(cidr, 0))])
    error_message = "Cada elemento de allowed_ingress_cidrs debe ser un bloque CIDR válido."
  }

  validation {
    condition     = !contains(var.allowed_ingress_cidrs, "0.0.0.0/0")
    error_message = "El ingreso irrestricto desde 0.0.0.0/0 no está permitido; declare únicamente los CIDR autorizados."
  }
}

variable "tags" {
  description = "Etiquetas adicionales del equipo o del servicio que se combinan con las etiquetas comunes de proyecto y ambiente."
  type        = map(string)
  default     = {}
}

variable "network_allowed_ingress_cidr" {
  description = "CIDR de origen autorizado para el tráfico de entrada hacia el servicio de red. Debe ser un bloque CIDR válido y nunca 0.0.0.0/0."
  type        = string
  default     = null

  validation {
    condition     = var.network_allowed_ingress_cidr == null ? true : can(cidrhost(var.network_allowed_ingress_cidr, 0))
    error_message = "network_allowed_ingress_cidr debe ser un bloque CIDR válido, por ejemplo 10.0.0.0/16."
  }

  validation {
    condition     = var.network_allowed_ingress_cidr != "0.0.0.0/0"
    error_message = "network_allowed_ingress_cidr no puede ser 0.0.0.0/0; declare un origen autorizado explícito."
  }
}

variable "service_vpc_id" {
  description = "Identificador de la VPC a la que pertenece la red del servicio. Lo entrega la composición raíz a partir de la VPC creada."
  type        = string
  default     = null

  validation {
    condition     = var.service_vpc_id == null ? true : can(regex("^vpc-[a-z0-9]+$", var.service_vpc_id))
    error_message = "service_vpc_id debe tener el formato de un identificador de VPC de AWS, por ejemplo vpc-0123abcd."
  }
}

variable "network_service_name" {
  description = "Nombre lógico del servicio de red utilizado para nombrar y etiquetar los recursos de red del servicio de notificaciones."
  type        = string
  default     = null

  validation {
    condition     = var.network_service_name == null ? true : length(var.network_service_name) >= 3 && length(var.network_service_name) <= 64
    error_message = "network_service_name debe tener entre 3 y 64 caracteres."
  }
}

variable "network_service_tags" {
  description = "Etiquetas específicas del servicio de red que se combinan con las etiquetas comunes de proyecto y ambiente."
  type        = map(string)
  default     = {}
}

variable "network_subnet_cidr" {
  description = "Bloque CIDR de la subred de red del servicio. Debe ser válido y estar contenido en el CIDR de la VPC recibido por la composición."
  type        = string
  default     = null

  validation {
    condition     = var.network_subnet_cidr == null ? true : can(cidrhost(var.network_subnet_cidr, 0))
    error_message = "network_subnet_cidr debe ser un bloque CIDR válido, por ejemplo 10.0.1.0/24."
  }
}

// === ARCHIVO: modules/network/service/outputs.tf ===
# Identificadores de red que la composicion raiz entrega a los modulos de computo y validacion.
# Solo se exponen referencias estables; las reglas, los CIDR y las credenciales permanecen fuera de estas salidas.

output "subnet_id" {
  description = "Identificador de la subred del servicio de notificaciones, creada dentro de la VPC y la zona de disponibilidad recibidas por composicion."
  value       = aws_subnet.notifications.id
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad del servicio, cuyas reglas restringen el ingreso al puerto configurado y a los origenes autorizados."
  value       = aws_security_group.notifications.id
}

output "service_subnet_id" {
  description = "Nombre explicito para composiciones que distinguen la subred del servicio de otras subredes; contiene el mismo identificador que subnet_id."
  value       = aws_subnet.notifications.id
}

output "service_security_group_id" {
  description = "Nombre explicito para composiciones que requieren el grupo de seguridad del servicio; contiene el mismo identificador que security_group_id."
  value       = aws_security_group.notifications.id
}

// === ARCHIVO: modules/compute/variables.tf ===
# Entradas del modulo de computo. La red, la AMI y las etiquetas se reciben
# por composicion para que el mismo modulo pueda utilizarse en otros ambientes.

variable "project_name" {
  description = "Nombre logico del proyecto, utilizado en los nombres y etiquetas del recurso."
  type        = string
  default     = "notificaciones"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "project_name no puede estar vacio."
  }
}

variable "environment" {
  description = "Ambiente de despliegue, por ejemplo test, staging o prod."
  type        = string
  default     = "test"

  validation {
    condition     = length(trimspace(var.environment)) > 0
    error_message = "environment no puede estar vacio."
  }
}

variable "name" {
  description = "Nombre completo opcional para la instancia. Tiene prioridad sobre instance_name."
  type        = string
  default     = null

  validation {
    condition     = var.name == null ? true : length(trimspace(var.name)) > 0
    error_message = "name debe ser null o contener un nombre valido."
  }
}

variable "instance_name" {
  description = "Alias opcional de name para facilitar la composicion desde el modulo raiz."
  type        = string
  default     = null
}

variable "ami_id" {
  description = "Identificador de la AMI que se utilizara para aprovisionar la instancia."
  type        = string
  default     = null

  validation {
    condition     = var.ami_id == null ? true : can(regex("^ami-[0-9a-zA-Z]+$", var.ami_id))
    error_message = "ami_id debe ser null o tener el formato ami-xxxxxxxx."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 que determina la capacidad de computo asignada."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener un formato valido, por ejemplo t3.micro."
  }
}

variable "vpc_id" {
  description = "VPC en la que se encuentra la subred de destino. Se recibe para mantener trazable la composicion de red."
  type        = string
  default     = null

  validation {
    condition     = var.vpc_id == null ? true : can(regex("^vpc-[0-9a-zA-Z]+$", var.vpc_id))
    error_message = "vpc_id debe ser null o tener el formato vpc-xxxxxxxx."
  }
}

variable "subnet_id" {
  description = "Subred en la que debe ubicarse la instancia. No se calcula ni se descubre dentro del modulo."
  type        = string
  default     = null

  validation {
    condition     = var.subnet_id == null ? true : can(regex("^subnet-[0-9a-zA-Z]+$", var.subnet_id))
    error_message = "subnet_id debe ser null o tener el formato subnet-xxxxxxxx."
  }
}

variable "availability_zone" {
  description = "Zona de disponibilidad opcional cuando la composicion necesita fijarla explicitamente."
  type        = string
  default     = null
}

variable "security_group_id" {
  description = "Grupo de seguridad principal opcional asociado a la interfaz de red de la instancia."
  type        = string
  default     = null

  validation {
    condition     = var.security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.security_group_id))
    error_message = "security_group_id debe ser null o tener el formato sg-xxxxxxxx."
  }
}

variable "security_group_ids" {
  description = "Lista de grupos de seguridad que deben asociarse a la instancia."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for sg in var.security_group_ids : can(regex("^sg-[0-9a-zA-Z]+$", sg))])
    error_message = "Todos los elementos de security_group_ids deben ser identificadores sg- validos."
  }
}

variable "vpc_security_group_ids" {
  description = "Alias compatible con el argumento de AWS para recibir los grupos de seguridad de la VPC."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for sg in var.vpc_security_group_ids : can(regex("^sg-[0-9a-zA-Z]+$", sg))])
    error_message = "Todos los elementos de vpc_security_group_ids deben ser identificadores sg- validos."
  }
}

variable "root_volume_size" {
  description = "Tamano en GiB del volumen raiz de la instancia."
  type        = number
  default     = 20

  validation {
    condition     = var.root_volume_size >= 8 && var.root_volume_size <= 16384
    error_message = "root_volume_size debe estar entre 8 y 16384 GiB."
  }
}

variable "volume_size" {
  description = "Alias opcional de root_volume_size para composiciones que utilizan el nombre corto."
  type        = number
  default     = null

  validation {
    condition     = var.volume_size == null ? true : (var.volume_size >= 8 && var.volume_size <= 16384)
    error_message = "volume_size debe ser null o estar entre 8 y 16384 GiB."
  }
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el disco raiz."
  type        = string
  default     = "gp3"

  validation {
    condition     = contains(["gp2", "gp3", "io1", "io2", "standard"], var.root_volume_type)
    error_message = "root_volume_type debe ser gp2, gp3, io1, io2 o standard."
  }
}

variable "root_volume_encrypted" {
  description = "Indica si el volumen raiz debe cifrarse. El valor seguro por defecto es true."
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "Clave KMS opcional para cifrar el volumen raiz. Si es null se utiliza la clave administrada por AWS."
  type        = string
  default     = null
}

variable "associate_public_ip_address" {
  description = "Controla si la instancia recibe una IP publica. Por seguridad el valor por defecto es false."
  type        = bool
  default     = false
}

variable "metadata_http_endpoint" {
  description = "Estado del endpoint del servicio de metadatos de la instancia."
  type        = string
  default     = "enabled"

  validation {
    condition     = contains(["enabled", "disabled"], var.metadata_http_endpoint)
    error_message = "metadata_http_endpoint debe ser enabled o disabled."
  }
}

variable "metadata_http_tokens" {
  description = "Modo de autenticacion del servicio de metadatos. required obliga a utilizar IMDSv2."
  type        = string
  default     = "required"

  validation {
    condition     = contains(["optional", "required"], var.metadata_http_tokens)
    error_message = "metadata_http_tokens debe ser optional o required."
  }
}

variable "metadata_http_put_response_hop_limit" {
  description = "Numero maximo de saltos permitido para las respuestas del servicio de metadatos."
  type        = number
  default     = 1

  validation {
    condition     = var.metadata_http_put_response_hop_limit >= 1 && var.metadata_http_put_response_hop_limit <= 64
    error_message = "metadata_http_put_response_hop_limit debe estar entre 1 y 64."
  }
}

variable "key_name" {
  description = "Par de claves opcional para acceso administrativo. No se generan ni almacenan claves privadas en el modulo."
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "Perfil de instancia IAM opcional que otorga permisos a las cargas ejecutadas en la instancia."
  type        = string
  default     = null
}

variable "user_data" {
  description = "Script de inicializacion opcional. No debe contener secretos ni credenciales."
  type        = string
  default     = null
}

variable "monitoring" {
  description = "Habilita el monitoreo detallado de CloudWatch cuando la composicion lo requiere."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Etiquetas especificas del servicio que se combinan con las etiquetas comunes del modulo."
  type        = map(string)
  default     = {}
}

variable "instance_id" {
  description = "Identificador opcional de una instancia administrada por otro modulo. Permite conservar una interfaz de salida durante la composicion sin duplicar recursos."
  type        = string
  default     = null
}

variable "public_ip" {
  description = "Direccion IPv4 publica opcional de una instancia administrada externamente. Permanece sin valor cuando no se habilita una IP publica."
  type        = string
  default     = null
}

variable "private_ip" {
  description = "Direccion IPv4 privada opcional de una instancia administrada externamente."
  type        = string
  default     = null
}

// === ARCHIVO: modules/compute/instance.tf ===
# Andamiaje del modulo de computo. Este archivo concentra la superficie de
# practica: las entradas y salidas ya estan conectadas, pero el recurso de
# aprovisionamiento no se implementa aqui para no duplicar la pieza compuesta
# por el modulo de red del servicio.

locals {
  instance_name = coalesce(
    var.name,
    var.instance_name,
    "${var.project_name}-${var.environment}-notificaciones"
  )

  instance_tags = merge(
    {
      Name        = local.instance_name
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Service     = "notificaciones"
    },
    var.tags
  )

  # Se normalizan las formas de entrada para que la practica reciba una sola
  # coleccion de grupos de seguridad, sin repetir identificadores.
  network_security_group_ids = distinct(compact(concat(
    var.security_group_id == null ? [] : [var.security_group_id],
    var.security_group_ids,
    var.vpc_security_group_ids
  )))

  effective_root_volume_size = (
    var.volume_size != null ? var.volume_size : var.root_volume_size
  )

  # Contrato de salida del andamiaje. Mientras la practica no implemente el
  # aprovisionamiento, estos valores solo reflejan los datos opcionales que
  # reciba la composicion; no se inventan identificadores ni direcciones IP.
  instance_contract = {
    id         = var.instance_id
    public_ip  = var.associate_public_ip_address ? var.public_ip : null
    private_ip = var.private_ip
  }
}

# TODO(reto): implementar aqui el aprovisionamiento de computo del modulo.
# La solucion debe utilizar local.instance_name, local.instance_tags,
# var.ami_id, var.instance_type, var.subnet_id y
# local.network_security_group_ids. Tambien debe aplicar cifrado del volumen
# raiz, IMDSv2 y las opciones de metadatos recibidas por variables.
#
# Al completar el recurso, sustituye los valores de local.instance_contract
# por sus atributos reales de identificador, IP publica e IP privada. No
# dupliques recursos de VPC, subred, grupo de seguridad ni validacion que ya
# pertenecen a otros modulos de la composicion.

// === ARCHIVO: modules/compute/outputs.tf ===
# Salidas del modulo de computo. Los alias mantienen una interfaz estable para
# el modulo raiz y para composiciones que utilizan los nombres de AWS.

output "instance_id" {
  description = "Identificador de la instancia de computo asociada a este modulo, o null si todavia no se ha aprovisionado o enlazado una instancia."
  value       = local.instance_contract.id
}

output "id" {
  description = "Alias corto de instance_id para consumidores que siguen la convencion de salida id de otros modulos."
  value       = local.instance_contract.id
}

output "public_ip" {
  description = "Direccion IPv4 publica asociada a la instancia. Es null cuando la instancia no tiene IP publica o cuando la practica aun no expone el atributo."
  value       = local.instance_contract.public_ip
}

output "public_ip_address" {
  description = "Alias descriptivo de public_ip para facilitar la integracion con salidas del modulo raiz."
  value       = local.instance_contract.public_ip
}

output "instance_public_ip" {
  description = "Alias de public_ip que identifica explicitamente la direccion como un atributo de la instancia."
  value       = local.instance_contract.public_ip
}

output "private_ip" {
  description = "Direccion IPv4 privada asociada a la instancia, o null mientras no exista una instancia aprovisionada o enlazada."
  value       = local.instance_contract.private_ip
}

output "instance_private_ip" {
  description = "Alias de private_ip para composiciones que nombran las salidas con el prefijo instance_."
  value       = local.instance_contract.private_ip
}

// === ARCHIVO: modules/validation/variables.tf ===
variable "instance_id" {
  description = "Identificador de la instancia EC2 que se sometera a validacion despues del despliegue. La composicion raiz debe suministrarlo desde el modulo de computo."
  type        = string

  validation {
    condition     = can(regex("^i-[0-9a-f]{8}([0-9a-f]{9})?$", var.instance_id))
    error_message = "instance_id debe tener el formato de un identificador de instancia EC2 valido, por ejemplo i-0123456789abcdef0."
  }
}

variable "expected_state" {
  description = "Estado en el que debe encontrarse la instancia para considerar satisfactoria la validacion posterior al despliegue."
  type        = string
  default     = "running"

  validation {
    condition     = contains(["pending", "running", "shutting-down", "terminated", "stopping", "stopped"], var.expected_state)
    error_message = "expected_state debe ser un estado valido del ciclo de vida de una instancia EC2."
  }
}

variable "expected_instance_state" {
  description = "Nombre alternativo para el estado esperado. Si se informa, tiene prioridad sobre expected_state y facilita la composicion con modulos que usan el nombre extendido."
  type        = string
  default     = null

  validation {
    condition     = var.expected_instance_state == null ? true : contains(["pending", "running", "shutting-down", "terminated", "stopping", "stopped"], var.expected_instance_state)
    error_message = "expected_instance_state debe ser nulo o un estado valido del ciclo de vida de una instancia EC2."
  }
}

variable "expected_subnet_id" {
  description = "Subred en la que debe estar conectada la instancia. Cuando se omite, la validacion no impone una subred concreta."
  type        = string
  default     = null

  validation {
    condition     = var.expected_subnet_id == null || can(regex("^subnet-[0-9a-f]{8}([0-9a-f]{9})?$", var.expected_subnet_id))
    error_message = "expected_subnet_id debe ser nulo o un identificador de subred valido."
  }
}

variable "expected_security_group_ids" {
  description = "Conjunto de grupos de seguridad que deben aparecer asociados a la instancia. La coleccion vacia desactiva esta comprobacion."
  type        = set(string)
  default     = []

  validation {
    condition = alltrue([
      for security_group_id in var.expected_security_group_ids :
      can(regex("^sg-[0-9a-f]{8}([0-9a-f]{9})?$", security_group_id))
    ])
    error_message = "Todos los elementos de expected_security_group_ids deben ser identificadores de grupos de seguridad validos."
  }
}

variable "expected_security_group_id" {
  description = "Grupo de seguridad individual que debe estar asociado a la instancia. Se ofrece como entrada de conveniencia para composiciones que exponen un unico grupo."
  type        = string
  default     = null

  validation {
    condition     = var.expected_security_group_id == null || can(regex("^sg-[0-9a-f]{8}([0-9a-f]{9})?$", var.expected_security_group_id))
    error_message = "expected_security_group_id debe ser nulo o un identificador de grupo de seguridad valido."
  }
}

variable "validation_timeout_seconds" {
  description = "Tiempo maximo, expresado en segundos, que el procedimiento de validacion puede esperar por la disponibilidad de la instancia."
  type        = number
  default     = 300

  validation {
    condition     = var.validation_timeout_seconds >= 30 && var.validation_timeout_seconds <= 3600 && floor(var.validation_timeout_seconds) == var.validation_timeout_seconds
    error_message = "validation_timeout_seconds debe ser un numero entero entre 30 y 3600 segundos."
  }
}

variable "timeout_seconds" {
  description = "Nombre alternativo para el tiempo maximo de validacion. Si se informa, sustituye a validation_timeout_seconds."
  type        = number
  default     = null

  validation {
    condition     = var.timeout_seconds == null ? true : (var.timeout_seconds >= 30 && var.timeout_seconds <= 3600 && floor(var.timeout_seconds) == var.timeout_seconds)
    error_message = "timeout_seconds debe ser nulo o un numero entero entre 30 y 3600 segundos."
  }
}

// === ARCHIVO: modules/validation/instance_validation.tf ===
# Andamiaje de la validación posterior al despliegue.
#
# Este módulo es de solo lectura: no crea, modifica, detiene ni reemplaza la
# instancia. La fuente de datos queda inerte para que la persona implemente la
# comprobación sin que el plan dependa de AWS en tiempo de validación.

locals {
  resolved_expected_state = var.expected_instance_state != null ? var.expected_instance_state : var.expected_state

  resolved_timeout_seconds = var.timeout_seconds != null ? var.timeout_seconds : var.validation_timeout_seconds

  resolved_security_group_ids = var.expected_security_group_id == null ? var.expected_security_group_ids : setunion(
    var.expected_security_group_ids,
    toset([var.expected_security_group_id])
  )
}

# TODO(reto): retirar el count de andamiaje y habilitar la lectura real de la
# instancia. La validación debe comprobar el estado, la subred y los grupos de
# seguridad usando los valores resueltos por este módulo.
data "aws_instance" "validation_target" {
  # TODO(reto): implementa este bloque
}

# TODO(reto): registrar la validación con postcondiciones sobre la fuente de
# datos o con un bloque check. Las condiciones deben fallar cuando el estado
# observado no coincida con local.resolved_expected_state, cuando la subred no
# coincida con var.expected_subnet_id o cuando falte alguno de los grupos de
# seguridad de local.resolved_security_group_ids. El tiempo máximo disponible
# para la comprobación es local.resolved_timeout_seconds.

// === ARCHIVO: modules/validation/outputs.tf ===
output "validation_id" {
  description = "Identificador de la lectura de solo lectura que acredita la validacion de la instancia. Permanece nulo mientras el andamiaje de practica esta inerte."
  value       = try(data.aws_instance.validation_target[0].id, null)
}

output "id" {
  description = "Alias corto de validation_id para mantener la misma convencion de salida que los demas modulos del proyecto."
  value       = try(data.aws_instance.validation_target[0].id, null)
}

output "validated_instance_id" {
  description = "Identificador de la instancia devuelto por la fuente de validacion. No debe interpretarse como una validacion satisfactoria hasta completar las postcondiciones del ejercicio."
  value       = try(data.aws_instance.validation_target[0].instance_id, null)
}

output "instance_id" {
  description = "Identificador de la instancia objetivo suministrado por la composicion raiz. Permite correlacionar la salida aunque la lectura de validacion aun no este habilitada."
  value       = var.instance_id
}

output "expected_instance_state" {
  description = "Estado que la implementacion de la validacion debe exigir a la instancia observada."
  value       = local.resolved_expected_state
}

output "validation_timeout_seconds" {
  description = "Tiempo maximo resuelto para la validacion posterior al despliegue, en segundos."
  value       = local.resolved_timeout_seconds
}

// === ARCHIVO: .terraform-version ===
1.9.8

// === ARCHIVO: environments/test/terraform.tfvars ===
# Valores del entorno de pruebas para el servicio de notificaciones.
# No contiene credenciales, identificadores de cuenta, AMI fijas ni secretos:
# la identidad y la AMI se resuelven dinamicamente en cada ejecucion.
#
# Uso explicito y auditable del despliegue:
#   terraform init -backend=false
#   terraform plan  -var-file=environments/test/terraform.tfvars
#   terraform apply -var-file=environments/test/terraform.tfvars
#
# Las credenciales se toman de la cadena estandar del AWS Provider
# (AWS_PROFILE, rol asumido o variables de entorno efimeras), nunca de este archivo.

# Identidad logica del proyecto y del ambiente. Estos valores alimentan los
# nombres y las etiquetas comunes de todos los recursos del despliegue.
project_name = "notificaciones"
environment  = "test"

# Direccionamiento de la red del servicio. El CIDR de la subred se mantiene
# como una entrada independiente y verificable, contenida dentro de la VPC.
vpc_cidr          = "10.0.0.0/16"
subnet_cidr       = "10.0.1.0/24"
availability_zone = "us-east-1a"

# Exposicion minima del servicio: solo el puerto de la aplicacion y unicamente
# desde rangos privados autorizados. No se habilita ingreso irrestricto.
service_port          = 8080
allowed_ingress_cidrs = ["10.0.0.0/16"]

# Perfil de computo del entorno de pruebas y tamano del volumen raiz cifrado.
# La AMI no se fija aqui: se omite ami_id para que la resolucion dinamica
# seleccione la imagen vigente del sistema operativo soportado.
instance_type    = "t3.micro"
root_volume_size = 20

# Etiquetas comunes para trazabilidad, costo y gobierno del entorno.
tags = {
  Project     = "notificaciones"
  Environment = "test"
  ManagedBy   = "Terraform"
  Owner       = "platform-engineering"
  CostCenter  = "notifications-nonprod"
}

// === ARCHIVO: main.tf ===
# Composición raíz del entorno de pruebas. Los módulos hijos reciben todos sus
# datos por entradas y no consultan variables globales ni archivos tfvars.

locals {
  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
      Service     = "notificaciones"
    },
    var.tags
  )

  vpc_name     = "${var.project_name}-${var.environment}-vpc"
  service_name = "${var.project_name}-${var.environment}-network"
  compute_name = "${var.project_name}-${var.environment}-compute"
}

module "identity" {
  source = "./modules/identity"
}

module "network_vpc" {
  source = "./modules/network/vpc"

  project_name         = var.project_name
  environment          = var.environment
  name                 = local.vpc_name
  cidr_block           = var.vpc_cidr
  vpc_cidr             = var.vpc_cidr
  common_tags          = local.common_tags
  tags                 = local.common_tags
  enable_dns_support   = true
  enable_dns_hostnames = "true"
  instance_tenancy     = "default"
}

module "network_service" {
  source = "./modules/network/service"

  project_name             = var.project_name
  environment              = var.environment
  subnet_cidr              = var.subnet_cidr
  availability_zone        = var.availability_zone
  enable_dns_support       = true
  enable_dns_hostnames     = true
  map_public_ip_on_launch  = false
  allowed_ingress_cidrs    = var.allowed_ingress_cidrs
  notification_vpc_cidr    = var.vpc_cidr
  notification_ami_id      = local.selected_ami_id
  notification_instance_type = var.instance_type
  notification_root_volume_size = var.root_volume_size
  notification_service_port = var.service_port

  tags = merge(
    local.common_tags,
    {
      Name      = local.service_name
      Component = "network-service"
    }
  )
}

module "compute" {
  source = "./modules/compute"

  project_name                       = var.project_name
  environment                        = var.environment
  name                               = local.compute_name
  instance_name                      = local.compute_name
  ami_id                             = local.selected_ami_id
  instance_type                      = var.instance_type
  vpc_id                             = module.network_vpc.vpc_id
  subnet_id                          = module.network_service.service_subnet_id
  availability_zone                  = var.availability_zone
  security_group_id                  = module.network_service.service_security_group_id
  security_group_ids                 = [module.network_service.service_security_group_id]
  vpc_security_group_ids             = [module.network_service.service_security_group_id]
  root_volume_size                   = var.root_volume_size
  volume_size                        = var.root_volume_size
  root_volume_type                   = "gp3"
  root_volume_encrypted              = true
  associate_public_ip_address        = false
  metadata_http_endpoint             = "enabled"
  metadata_http_tokens               = "required"
  metadata_http_put_response_hop_limit = 1
  monitoring                         = false

  tags = merge(
    local.common_tags,
    {
      Name      = local.compute_name
      Component = "notification-compute"
    }
  )
}

module "validation" {
  source = "./modules/validation"

  instance_id                  = module.compute.instance_id
  expected_state               = "running"
  expected_instance_state      = "running"
  expected_subnet_id           = module.network_service.service_subnet_id
  expected_security_group_ids  = toset([module.network_service.service_security_group_id])
  expected_security_group_id   = module.network_service.service_security_group_id
  validation_timeout_seconds   = 300
  timeout_seconds              = 300
}

// === ARCHIVO: ami.tf ===
# Resolución dinámica de la imagen. El propietario y el patrón de nombre se
# mantienen centralizados para evitar identificadores de AMI propios de una
# cuenta o región. Un valor explícito en var.ami_id actúa como override.

locals {
  ami_owners       = ["amazon"]
  ami_name_pattern = "al2023-ami-2023.*-kernel-*-x86_64"

  selected_ami_id = var.ami_id == null ? data.aws_ami.notification_service.id : (
    trimspace(var.ami_id) == "" ? data.aws_ami.notification_service.id : var.ami_id
  )
}

data "aws_ami" "notification_service" {
  most_recent = true
  owners      = local.ami_owners

  filter {
    name   = "name"
    values = [local.ami_name_pattern]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

// === ARCHIVO: outputs.tf ===
# Salidas de auditoría y composición. No se exponen credenciales ni material
# sensible; la IP pública puede ser nula porque la instancia se crea sin ella.

output "account_id" {
  description = "Cuenta de AWS autenticada por el proveedor durante el despliegue."
  value       = module.identity.account_id
}

output "vpc_id" {
  description = "Identificador de la VPC base compuesta para el entorno."
  value       = module.network_vpc.vpc_id
}

output "service_subnet_id" {
  description = "Subred del servicio entregada por el módulo de red."
  value       = module.network_service.service_subnet_id
}

output "service_security_group_id" {
  description = "Grupo de seguridad asociado al servicio de notificaciones."
  value       = module.network_service.service_security_group_id
}

output "selected_ami_id" {
  description = "AMI explícita o resuelta dinámicamente que consume el cómputo."
  value       = local.selected_ami_id
}

output "instance_id" {
  description = "Identificador de la instancia aprovisionada para el servicio."
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "IP pública reportada por el módulo de cómputo; normalmente nula en este diseño."
  value       = module.compute.instance_public_ip
}

output "instance_private_ip" {
  description = "Dirección privada de la instancia dentro de la red del servicio."
  value       = module.compute.instance_private_ip
}

output "validation_id" {
  description = "Identificador de la lectura de validación posterior al despliegue."
  value       = module.validation.validation_id
}

output "validation_result" {
  description = "Resultado estructurado de la comprobación de estado y asociaciones de red."
  value = {
    validation_id   = module.validation.validation_id
    instance_id     = module.validation.validated_instance_id
    expected_state  = module.validation.expected_instance_state
    timeout_seconds = module.validation.validation_timeout_seconds
  }
}
```
