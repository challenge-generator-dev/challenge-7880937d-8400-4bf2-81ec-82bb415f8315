# Definición de la VPC del servicio de notificaciones.
#
# Este módulo es el dueño de la VPC. La lógica de subred y de la fuente de
# datos de la instancia vive en sus propios módulos y se consume por composición.
#
# TODO(reto): completa la definición de la VPC del servicio de notificaciones.
# Configura las propiedades de red, DNS, tenancy y etiquetado usando las
# variables y locals de este módulo. Debe quedar como una VPC real con
# enable_dns_support, enable_dns_hostnames, instance_tenancy, cidr_block y tags.
resource "aws_vpc" "this" {
  # TODO(reto): implementa este bloque
}