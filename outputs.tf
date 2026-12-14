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