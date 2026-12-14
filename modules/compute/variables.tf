# Entradas del modulo de computo. La red, la AMI y las etiquetas se reciben
# por composicion para que el mismo modulo pueda utilizarse en otros ambientes.

variable "project_name" {
  description = "Nombre logico del proyecto, utilizado en los nombres y etiquetas del recurso."
  type        = string
  default     = "notificaciones"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "project_name no puede estar vacio."
  }
}

variable "environment" {
  description = "Ambiente de despliegue, por ejemplo test, staging o prod."
  type        = string
  default     = "test"

  validation {
    condition     = length(trimspace(var.environment)) > 0
    error_message = "environment no puede estar vacio."
  }
}

variable "name" {
  description = "Nombre completo opcional para la instancia. Tiene prioridad sobre instance_name."
  type        = string
  default     = null

  validation {
    condition     = var.name == null ? true : length(trimspace(var.name)) > 0
    error_message = "name debe ser null o contener un nombre valido."
  }
}

variable "instance_name" {
  description = "Alias opcional de name para facilitar la composicion desde el modulo raiz."
  type        = string
  default     = null
}

variable "ami_id" {
  description = "Identificador de la AMI que se utilizara para aprovisionar la instancia."
  type        = string
  default     = null

  validation {
    condition     = var.ami_id == null ? true : can(regex("^ami-[0-9a-zA-Z]+$", var.ami_id))
    error_message = "ami_id debe ser null o tener el formato ami-xxxxxxxx."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 que determina la capacidad de computo asignada."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener un formato valido, por ejemplo t3.micro."
  }
}

variable "vpc_id" {
  description = "VPC en la que se encuentra la subred de destino. Se recibe para mantener trazable la composicion de red."
  type        = string
  default     = null

  validation {
    condition     = var.vpc_id == null ? true : can(regex("^vpc-[0-9a-zA-Z]+$", var.vpc_id))
    error_message = "vpc_id debe ser null o tener el formato vpc-xxxxxxxx."
  }
}

variable "subnet_id" {
  description = "Subred en la que debe ubicarse la instancia. No se calcula ni se descubre dentro del modulo."
  type        = string
  default     = null

  validation {
    condition     = var.subnet_id == null ? true : can(regex("^subnet-[0-9a-zA-Z]+$", var.subnet_id))
    error_message = "subnet_id debe ser null o tener el formato subnet-xxxxxxxx."
  }
}

variable "availability_zone" {
  description = "Zona de disponibilidad opcional cuando la composicion necesita fijarla explicitamente."
  type        = string
  default     = null
}

variable "security_group_id" {
  description = "Grupo de seguridad principal opcional asociado a la interfaz de red de la instancia."
  type        = string
  default     = null

  validation {
    condition     = var.security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.security_group_id))
    error_message = "security_group_id debe ser null o tener el formato sg-xxxxxxxx."
  }
}

variable "security_group_ids" {
  description = "Lista de grupos de seguridad que deben asociarse a la instancia."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for sg in var.security_group_ids : can(regex("^sg-[0-9a-zA-Z]+$", sg))])
    error_message = "Todos los elementos de security_group_ids deben ser identificadores sg- validos."
  }
}

variable "vpc_security_group_ids" {
  description = "Alias compatible con el argumento de AWS para recibir los grupos de seguridad de la VPC."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for sg in var.vpc_security_group_ids : can(regex("^sg-[0-9a-zA-Z]+$", sg))])
    error_message = "Todos los elementos de vpc_security_group_ids deben ser identificadores sg- validos."
  }
}

variable "root_volume_size" {
  description = "Tamano en GiB del volumen raiz de la instancia."
  type        = number
  default     = 20

  validation {
    condition     = var.root_volume_size >= 8 && var.root_volume_size <= 16384
    error_message = "root_volume_size debe estar entre 8 y 16384 GiB."
  }
}

variable "volume_size" {
  description = "Alias opcional de root_volume_size para composiciones que utilizan el nombre corto."
  type        = number
  default     = null

  validation {
    condition     = var.volume_size == null ? true : (var.volume_size >= 8 && var.volume_size <= 16384)
    error_message = "volume_size debe ser null o estar entre 8 y 16384 GiB."
  }
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el disco raiz."
  type        = string
  default     = "gp3"

  validation {
    condition     = contains(["gp2", "gp3", "io1", "io2", "standard"], var.root_volume_type)
    error_message = "root_volume_type debe ser gp2, gp3, io1, io2 o standard."
  }
}

variable "root_volume_encrypted" {
  description = "Indica si el volumen raiz debe cifrarse. El valor seguro por defecto es true."
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "Clave KMS opcional para cifrar el volumen raiz. Si es null se utiliza la clave administrada por AWS."
  type        = string
  default     = null
}

variable "associate_public_ip_address" {
  description = "Controla si la instancia recibe una IP publica. Por seguridad el valor por defecto es false."
  type        = bool
  default     = false
}

variable "metadata_http_endpoint" {
  description = "Estado del endpoint del servicio de metadatos de la instancia."
  type        = string
  default     = "enabled"

  validation {
    condition     = contains(["enabled", "disabled"], var.metadata_http_endpoint)
    error_message = "metadata_http_endpoint debe ser enabled o disabled."
  }
}

variable "metadata_http_tokens" {
  description = "Modo de autenticacion del servicio de metadatos. required obliga a utilizar IMDSv2."
  type        = string
  default     = "required"

  validation {
    condition     = contains(["optional", "required"], var.metadata_http_tokens)
    error_message = "metadata_http_tokens debe ser optional o required."
  }
}

variable "metadata_http_put_response_hop_limit" {
  description = "Numero maximo de saltos permitido para las respuestas del servicio de metadatos."
  type        = number
  default     = 1

  validation {
    condition     = var.metadata_http_put_response_hop_limit >= 1 && var.metadata_http_put_response_hop_limit <= 64
    error_message = "metadata_http_put_response_hop_limit debe estar entre 1 y 64."
  }
}

variable "key_name" {
  description = "Par de claves opcional para acceso administrativo. No se generan ni almacenan claves privadas en el modulo."
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "Perfil de instancia IAM opcional que otorga permisos a las cargas ejecutadas en la instancia."
  type        = string
  default     = null
}

variable "user_data" {
  description = "Script de inicializacion opcional. No debe contener secretos ni credenciales."
  type        = string
  default     = null
}

variable "monitoring" {
  description = "Habilita el monitoreo detallado de CloudWatch cuando la composicion lo requiere."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Etiquetas especificas del servicio que se combinan con las etiquetas comunes del modulo."
  type        = map(string)
  default     = {}
}

variable "instance_id" {
  description = "Identificador opcional de una instancia administrada por otro modulo. Permite conservar una interfaz de salida durante la composicion sin duplicar recursos."
  type        = string
  default     = null
}

variable "public_ip" {
  description = "Direccion IPv4 publica opcional de una instancia administrada externamente. Permanece sin valor cuando no se habilita una IP publica."
  type        = string
  default     = null
}

variable "private_ip" {
  description = "Direccion IPv4 privada opcional de una instancia administrada externamente."
  type        = string
  default     = null
}