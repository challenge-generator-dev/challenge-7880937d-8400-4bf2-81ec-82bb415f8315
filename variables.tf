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