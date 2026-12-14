# Andamiaje del modulo de computo. Este archivo concentra la superficie de
# practica: las entradas y salidas ya estan conectadas, pero el recurso de
# aprovisionamiento no se implementa aqui para no duplicar la pieza compuesta
# por el modulo de red del servicio.

locals {
  instance_name = coalesce(
    var.name,
    var.instance_name,
    "${var.project_name}-${var.environment}-notificaciones"
  )

  instance_tags = merge(
    {
      Name        = local.instance_name
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Service     = "notificaciones"
    },
    var.tags
  )

  # Se normalizan las formas de entrada para que la practica reciba una sola
  # coleccion de grupos de seguridad, sin repetir identificadores.
  network_security_group_ids = distinct(compact(concat(
    var.security_group_id == null ? [] : [var.security_group_id],
    var.security_group_ids,
    var.vpc_security_group_ids
  )))

  effective_root_volume_size = (
    var.volume_size != null ? var.volume_size : var.root_volume_size
  )

  # Contrato de salida del andamiaje. Mientras la practica no implemente el
  # aprovisionamiento, estos valores solo reflejan los datos opcionales que
  # reciba la composicion; no se inventan identificadores ni direcciones IP.
  instance_contract = {
    id         = var.instance_id
    public_ip  = var.associate_public_ip_address ? var.public_ip : null
    private_ip = var.private_ip
  }
}

# TODO(reto): implementar aqui el aprovisionamiento de computo del modulo.
# La solucion debe utilizar local.instance_name, local.instance_tags,
# var.ami_id, var.instance_type, var.subnet_id y
# local.network_security_group_ids. Tambien debe aplicar cifrado del volumen
# raiz, IMDSv2 y las opciones de metadatos recibidas por variables.
#
# Al completar el recurso, sustituye los valores de local.instance_contract
# por sus atributos reales de identificador, IP publica e IP privada. No
# dupliques recursos de VPC, subred, grupo de seguridad ni validacion que ya
# pertenecen a otros modulos de la composicion.