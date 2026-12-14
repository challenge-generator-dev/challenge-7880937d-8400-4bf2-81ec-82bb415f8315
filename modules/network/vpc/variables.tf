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