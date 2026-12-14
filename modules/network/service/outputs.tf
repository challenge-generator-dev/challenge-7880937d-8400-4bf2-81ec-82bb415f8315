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