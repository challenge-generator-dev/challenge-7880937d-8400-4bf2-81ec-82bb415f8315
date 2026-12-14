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