# Valores del entorno de pruebas para el servicio de notificaciones.
# No contiene credenciales, identificadores de cuenta, AMI fijas ni secretos:
# la identidad y la AMI se resuelven dinamicamente en cada ejecucion.
#
# Uso explicito y auditable del despliegue:
#   terraform init -backend=false
#   terraform plan  -var-file=environments/test/terraform.tfvars
#   terraform apply -var-file=environments/test/terraform.tfvars
#
# Las credenciales se toman de la cadena estandar del AWS Provider
# (AWS_PROFILE, rol asumido o variables de entorno efimeras), nunca de este archivo.

# Identidad logica del proyecto y del ambiente. Estos valores alimentan los
# nombres y las etiquetas comunes de todos los recursos del despliegue.
project_name = "notificaciones"
environment  = "test"

# Direccionamiento de la red del servicio. El CIDR de la subred se mantiene
# como una entrada independiente y verificable, contenida dentro de la VPC.
vpc_cidr          = "10.0.0.0/16"
subnet_cidr       = "10.0.1.0/24"
availability_zone = "us-east-1a"

# Exposicion minima del servicio: solo el puerto de la aplicacion y unicamente
# desde rangos privados autorizados. No se habilita ingreso irrestricto.
service_port          = 8080
allowed_ingress_cidrs = ["10.0.0.0/16"]

# Perfil de computo del entorno de pruebas y tamano del volumen raiz cifrado.
# La AMI no se fija aqui: se omite ami_id para que la resolucion dinamica
# seleccione la imagen vigente del sistema operativo soportado.
instance_type    = "t3.micro"
root_volume_size = 20

# Etiquetas comunes para trazabilidad, costo y gobierno del entorno.
tags = {
  Project     = "notificaciones"
  Environment = "test"
  ManagedBy   = "Terraform"
  Owner       = "platform-engineering"
  CostCenter  = "notifications-nonprod"
}