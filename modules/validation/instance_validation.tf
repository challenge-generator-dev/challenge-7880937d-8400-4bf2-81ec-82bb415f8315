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