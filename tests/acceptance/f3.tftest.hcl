# Pruebas de aceptacion de la fase f3.
# Ejercitan la fuente de datos de validacion del modulo de red del servicio
# usando un proveedor AWS simulado: sin red, sin credenciales y sin apply.

mock_provider "aws" {
  mock_data "aws_instance" {
    defaults = {
      instance_state         = "running"
      subnet_id              = "subnet-esperada"
      vpc_security_group_ids = ["sg-esperado"]
    }
  }
}

run "validacion-instancia-operativa" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-0123456789abcdef0"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  assert {
    condition     = data.aws_instance.notification_service_validation.instance_state == "running"
    error_message = "La instancia leida debe estar en estado running para dar por valida la infraestructura."
  }

  assert {
    condition     = data.aws_instance.notification_service_validation.subnet_id == "subnet-esperada"
    error_message = "La subred observada debe coincidir exactamente con la subred esperada."
  }

  assert {
    condition     = contains(data.aws_instance.notification_service_validation.vpc_security_group_ids, "sg-esperado")
    error_message = "El grupo de seguridad observado debe coincidir con el grupo esperado."
  }
}

run "validacion-instancia-inexistente" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-00000000000000000"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  # El doble simula una lectura sin resultado: no hay instancia utilizable
  # para el identificador entregado y la validacion debe fallar.
  override_data {
    target = data.aws_instance.notification_service_validation
    values = {
      instance_state         = ""
      subnet_id              = ""
      vpc_security_group_ids = []
    }
  }

  expect_failures = [
    data.aws_instance.notification_service_validation,
  ]
}

run "validacion-instancia-detenida" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-0123456789abcdef0"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  # La instancia existe y sus asociaciones de red son correctas, pero su
  # estado observado es stopped: la validacion debe rechazarla.
  override_data {
    target = data.aws_instance.notification_service_validation
    values = {
      instance_state         = "stopped"
      subnet_id              = "subnet-esperada"
      vpc_security_group_ids = ["sg-esperado"]
    }
  }

  expect_failures = [
    data.aws_instance.notification_service_validation,
  ]
}

run "validacion-red-distinta" {
  command = plan

  module {
    source = "../../modules/network/service"
  }

  variables {
    notification_vpc_cidr        = "10.20.0.0/16"
    notification_instance_type   = "t3.micro"
    notification_root_volume_size = 20
    notification_instance_id     = "i-0123456789abcdef0"
    expected_subnet_id           = "subnet-esperada"
    expected_security_group_id   = "sg-esperado"
  }

  # La instancia esta running, pero quedo asociada a otra subred y a otro
  # grupo de seguridad: la comparacion de red debe fallar.
  override_data {
    target = data.aws_instance.notification_service_validation
    values = {
      instance_state         = "running"
      subnet_id              = "subnet-ajena"
      vpc_security_group_ids = ["sg-ajeno"]
    }
  }

  expect_failures = [
    data.aws_instance.notification_service_validation,
  ]
}