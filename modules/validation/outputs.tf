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