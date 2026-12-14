mock_provider "aws" {
  mock_data "aws_ami" {
    defaults = {
      id           = "ami-0123456789abcdef0"
      name         = "amzn2-ami-test"
      architecture = "x86_64"
      state        = "available"
    }
  }

  mock_data "aws_instance" {
    defaults = {
      id                      = "i-0123456789abcdef0"
      instance_state          = "running"
      subnet_id               = "subnet-0123456789abcdef0"
      vpc_security_group_ids  = ["sg-0123456789abcdef0"]
    }
  }

  mock_resource "aws_vpc" {
    defaults = {
      id = "vpc-0123456789abcdef0"
    }
  }

  mock_resource "aws_subnet" {
    defaults = {
      id = "subnet-0123456789abcdef0"
    }
  }

  mock_resource "aws_security_group" {
    defaults = {
      id = "sg-0123456789abcdef0"
    }
  }

  mock_resource "aws_instance" {
    defaults = {
      id = "i-0123456789abcdef0"
    }
  }
}

variables {
  service_vpc_id               = "vpc-0123456789abcdef0"
  network_service_name         = "notificaciones"
  network_subnet_cidr          = "10.20.1.0/24"
  network_availability_zone    = "us-east-1a"
  network_service_tags = {
    servicio = "notificaciones"
    entorno  = "test"
  }
  network_allowed_ingress_cidr = "10.20.0.0/16"

  notification_vpc_cidr        = "10.20.0.0/16"
  notification_service_port    = 443
  notification_ami_id          = "ami-0123456789abcdef0"
  notification_instance_type   = "t3.micro"
}

run "vpc-valida" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe usar el CIDR recibido por entrada."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support && aws_vpc.notifications.enable_dns_hostnames
    error_message = "La VPC debe habilitar el soporte y los nombres DNS."
  }

  assert {
    condition = aws_vpc.notifications.tags == {
      servicio = "notificaciones"
      entorno  = "test"
    }
    error_message = "La VPC debe conservar exactamente las etiquetas recibidas."
  }
}

run "vpc-cidr-invalido" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    notification_vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [
    var.notification_vpc_cidr
  ]
}

run "subred-valida" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_subnet.notifications.vpc_id == "vpc-0123456789abcdef0"
    error_message = "La subred debe asociarse a la VPC recibida."
  }

  assert {
    condition     = aws_subnet.notifications.cidr_block == "10.20.1.0/24"
    error_message = "La subred debe usar el CIDR independiente recibido."
  }

  assert {
    condition     = aws_subnet.notifications.availability_zone == "us-east-1a"
    error_message = "La subred debe ubicarse en la zona de disponibilidad recibida."
  }
}

run "subred-fuera-de-la-vpc" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    network_subnet_cidr = "10.30.0.0/24"
  }

  expect_failures = [
    check.network_addressing
  ]
}

run "sg-minimo-privilegio" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_security_group.notifications.vpc_id == "vpc-0123456789abcdef0"
    error_message = "El grupo de seguridad debe crearse dentro de la VPC recibida."
  }

  assert {
    condition = length(aws_security_group.notifications.ingress) == 1 &&
      one(aws_security_group.notifications.ingress).protocol == "tcp" &&
      one(aws_security_group.notifications.ingress).from_port == 443 &&
      one(aws_security_group.notifications.ingress).to_port == 443 &&
      length(one(aws_security_group.notifications.ingress).cidr_blocks) == 1 &&
      contains(tolist(one(aws_security_group.notifications.ingress).cidr_blocks), "10.20.0.0/16") &&
      !contains(tolist(one(aws_security_group.notifications.ingress).cidr_blocks), "0.0.0.0/0")
    error_message = "El grupo debe permitir unicamente TCP 443 desde el CIDR autorizado, sin origenes irrestrictos."
  }
}

run "sg-puerto-invalido" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    notification_service_port = 70000
  }

  expect_failures = [
    var.notification_service_port
  ]
}

run "instancia-conectada" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  assert {
    condition     = aws_instance.notification_service.ami == "ami-0123456789abcdef0"
    error_message = "La instancia debe usar la AMI recibida."
  }

  assert {
    condition     = aws_instance.notification_service.instance_type == "t3.micro"
    error_message = "La instancia debe usar el tipo recibido."
  }

  assert {
    condition     = aws_instance.notification_service.subnet_id == "subnet-0123456789abcdef0"
    error_message = "La instancia debe asociarse a la subred del modulo."
  }

  assert {
    condition = length(aws_instance.notification_service.vpc_security_group_ids) == 1 &&
      one(aws_instance.notification_service.vpc_security_group_ids) == "sg-0123456789abcdef0"
    error_message = "La instancia debe asociarse exclusivamente al grupo de seguridad del modulo."
  }
}

run "instancia-ami-inexistente" {
  command = plan

  module {
    source = "./modules/network/service"
  }

  variables {
    notification_ami_id = "ami-00000000"
  }

  expect_failures = [
    check.notification_ami
  ]
}