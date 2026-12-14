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