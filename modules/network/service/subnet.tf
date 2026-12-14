variable "notification_vpc_cidr" {
  description = "CIDR IPv4 de la VPC del servicio. Si no se indica, se utiliza el rango interno autorizado."
  type        = string
  default     = null

  validation {
    condition = var.notification_vpc_cidr == null || try(
      cidrhost(var.notification_vpc_cidr, 0) == split("/", var.notification_vpc_cidr)[0],
      false
    )
    error_message = "El CIDR de la VPC debe ser una direccion de red IPv4 valida en notacion CIDR."
  }
}

variable "notification_ami_id" {
  description = "AMI explicita para la instancia. Si es nula, se resuelve la imagen Amazon Linux vigente."
  type        = string
  default     = null

  validation {
    condition = var.notification_ami_id == null || can(
      regex("^ami-[0-9a-f]{8,17}$", var.notification_ami_id)
    )
    error_message = "La AMI debe tener el formato ami- seguido de entre 8 y 17 caracteres hexadecimales."
  }
}

variable "notification_instance_type" {
  description = "Tipo de instancia EC2 que se aprovisionara para el servicio."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z0-9-]+\\.[a-z0-9-]+$", var.notification_instance_type))
    error_message = "El tipo de instancia debe tener el formato familia.tamano, por ejemplo t3.micro."
  }
}

variable "notification_root_volume_size" {
  description = "Tamano en GiB del volumen raiz cifrado de la instancia."
  type        = number
  default     = 20

  validation {
    condition     = var.notification_root_volume_size >= 8 && var.notification_root_volume_size <= 1024
    error_message = "El volumen raiz debe tener entre 8 y 1024 GiB."
  }
}

locals {
  vpc_cidr_block = coalesce(var.notification_vpc_cidr, var.network_allowed_ingress_cidr)
  service_vpc_id = coalesce(var.service_vpc_id, aws_vpc.notifications.id)
  service_name   = coalesce(var.network_service_name, "notificaciones")
  service_tags   = var.network_service_tags

  vpc_prefix_length = try(
    tonumber(element(split("/", local.vpc_cidr_block), 1)),
    -1
  )

  subnet_prefix_length = try(
    tonumber(element(split("/", var.network_subnet_cidr), 1)),
    -1
  )

  vpc_ip_number = try(
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[0]) * 16777216 +
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[1]) * 65536 +
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[2]) * 256 +
    tonumber(split(".", cidrhost(local.vpc_cidr_block, 0))[3]),
    -1
  )

  subnet_ip_number = try(
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[0]) * 16777216 +
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[1]) * 65536 +
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[2]) * 256 +
    tonumber(split(".", cidrhost(var.network_subnet_cidr, 0))[3]),
    -1
  )

  subnet_is_network_address = try(
    cidrhost(var.network_subnet_cidr, 0) == split("/", var.network_subnet_cidr)[0],
    false
  )

  subnet_within_vpc = try(
    local.vpc_ip_number >= 0 &&
    local.subnet_ip_number >= 0 &&
    local.vpc_prefix_length >= 0 &&
    local.vpc_prefix_length < 32 &&
    local.subnet_prefix_length > local.vpc_prefix_length &&
    local.subnet_prefix_length <= 32 &&
    floor(local.subnet_ip_number / pow(2, 32 - local.vpc_prefix_length)) ==
      floor(local.vpc_ip_number / pow(2, 32 - local.vpc_prefix_length)),
    false
  )

  resolved_ami_id = var.notification_ami_id == null ? (
    data.aws_ami.notification_service[0].id
    ) : (
    data.aws_ami.notification_service_by_id[0].id
  )
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}

resource "aws_subnet" "notifications" {
  # TODO(reto): implementa este bloque
}

check "network_addressing" {
  assert {
    condition     = local.subnet_is_network_address && local.subnet_within_vpc
    error_message = "El CIDR de la subred debe ser una red valida contenida en el CIDR de la VPC."
  }
}

data "aws_ami" "notification_service" {
  count = var.notification_ami_id == null ? 1 : 0

  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

data "aws_ami" "notification_service_by_id" {
  count = var.notification_ami_id == null ? 0 : 1

  most_recent = true

  filter {
    name   = "image-id"
    values = [var.notification_ami_id]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

check "notification_ami" {
  assert {
    condition = var.notification_ami_id == null || try(
      data.aws_ami.notification_service_by_id[0].id == var.notification_ami_id,
      false
    )
    error_message = "La AMI indicada no existe o no esta disponible en la cuenta y region configuradas."
  }
}

resource "aws_instance" "notification_service" {
  # TODO(reto): implementa este bloque
}

data "aws_instance" "notification_service_validation" {
  # TODO(reto): implementa este bloque
}

check "notification_service_validation" {
  assert {
    condition = try(
      data.aws_instance.notification_service_validation.instance_state == "running",
      false
    )
    error_message = "La instancia del servicio no se encuentra en estado running."
  }

  assert {
    condition = try(
      data.aws_instance.notification_service_validation.subnet_id == aws_subnet.notifications.id,
      false
    )
    error_message = "La instancia no esta asociada a la subred esperada."
  }

  assert {
    condition = try(
      contains(
        data.aws_instance.notification_service_validation.vpc_security_group_ids,
        aws_security_group.notifications.id
      ),
      false
    )
    error_message = "La instancia no esta asociada al grupo de seguridad esperado."
  }
}