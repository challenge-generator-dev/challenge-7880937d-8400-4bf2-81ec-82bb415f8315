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