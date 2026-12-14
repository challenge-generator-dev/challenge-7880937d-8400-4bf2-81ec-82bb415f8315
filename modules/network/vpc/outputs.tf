# Contrato de salida de la VPC. Los modulos consumidores usan estos valores en
# lugar de reconstruir identificadores o repetir el bloque CIDR.

output "vpc_id" {
  description = "Identificador de la VPC que deben recibir la subred y el grupo de seguridad del servicio."
  value       = aws_vpc.this.id
}

output "id" {
  description = "Alias corto del identificador de la VPC para composiciones que siguen la convencion de salida id."
  value       = aws_vpc.this.id
}

output "cidr_block" {
  description = "Bloque CIDR IPv4 efectivamente configurado en la VPC."
  value       = aws_vpc.this.cidr_block
}

output "vpc_cidr_block" {
  description = "Bloque CIDR de la VPC con nombre explicito para las reglas de seguridad del servicio."
  value       = aws_vpc.this.cidr_block
}

output "vpc_cidr" {
  description = "Alias del bloque CIDR para consumidores que nombran la entrada de red como vpc_cidr."
  value       = aws_vpc.this.cidr_block
}