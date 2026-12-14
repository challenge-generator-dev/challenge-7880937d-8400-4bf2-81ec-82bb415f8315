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