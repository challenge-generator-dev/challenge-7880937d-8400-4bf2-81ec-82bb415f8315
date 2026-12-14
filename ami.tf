# Resolución dinámica de la imagen. El propietario y el patrón de nombre se
# mantienen centralizados para evitar identificadores de AMI propios de una
# cuenta o región. Un valor explícito en var.ami_id actúa como override.

locals {
  ami_owners       = ["amazon"]
  ami_name_pattern = "al2023-ami-2023.*-kernel-*-x86_64"

  selected_ami_id = var.ami_id == null ? data.aws_ami.notification_service.id : (
    trimspace(var.ami_id) == "" ? data.aws_ami.notification_service.id : var.ami_id
  )
}

data "aws_ami" "notification_service" {
  most_recent = true
  owners      = local.ami_owners

  filter {
    name   = "name"
    values = [local.ami_name_pattern]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}