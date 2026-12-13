# Variables de entrada del modulo raiz. Los valores por ambiente se definen en
# environments/<ambiente>/terraform.tfvars; este archivo no contiene credenciales.

variable "project" {
  description = "Nombre corto del proyecto usado en nombres y etiquetas de los recursos."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{0,30}[a-z0-9]$", var.project))
    error_message = "project debe tener entre 2 y 32 caracteres, usar minusculas, numeros o guiones, y comenzar y terminar con un caracter alfanumerico."
  }
}

variable "environment" {
  description = "Nombre del ambiente desplegado, por ejemplo dev o prod."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,14}$", var.environment))
    error_message = "environment debe comenzar con una letra y contener unicamente minusculas, numeros o guiones, con un maximo de 15 caracteres."
  }
}

variable "aws_region" {
  description = "Region AWS del despliegue. Debe coincidir con la region configurada en providers.tf."
  type        = string
  nullable    = false
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+$", var.aws_region))
    error_message = "aws_region debe tener un formato AWS valido, por ejemplo us-east-1 o eu-west-1."
  }
}

variable "expected_account_id" {
  description = "Cuenta AWS de 12 digitos autorizada para ejecutar el plan del ambiente."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[0-9]{12}$", var.expected_account_id))
    error_message = "expected_account_id debe contener exactamente 12 digitos, sin espacios ni guiones."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC del servicio de notificaciones."
  type        = string
  nullable    = false
  default     = "10.20.0.0/16"

  validation {
    condition = (
      can(cidrnetmask(var.vpc_cidr)) &&
      try(
        tonumber(split("/", var.vpc_cidr)[1]) >= 16 &&
        tonumber(split("/", var.vpc_cidr)[1]) <= 24,
        false
      )
    )
    error_message = "vpc_cidr debe ser un CIDR IPv4 valido con una mascara entre /16 y /24."
  }
}

variable "private_subnets" {
  description = "Mapa de subredes privadas. Cada entrada define su CIDR y una zona de disponibilidad; se requieren al menos dos AZ distintas."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  nullable = false

  default = {
    private-a = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    private-b = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  validation {
    condition = (
      length(var.private_subnets) >= 2 &&
      alltrue([
        for name, subnet in var.private_subnets :
        length(trimspace(name)) > 0 &&
        can(cidrnetmask(subnet.cidr_block)) &&
        length(trimspace(subnet.availability_zone)) > 0
      ])
    )
    error_message = "private_subnets debe contener al menos dos entradas con nombre, CIDR IPv4 valido y zona de disponibilidad."
  }

  validation {
    condition = (
      length(distinct([
        for subnet in values(var.private_subnets) :
        subnet.availability_zone
      ])) == length(var.private_subnets)
    )
    error_message = "Cada subred privada debe estar en una zona de disponibilidad distinta para mantener la distribucion multi-AZ."
  }
}

variable "ingress_rules" {
  description = "Reglas de entrada del grupo de seguridad. Solo se admiten CIDR internos o corporativos; 0.0.0.0/0 no es valido para ingress."
  type = list(object({
    description = optional(string, "Regla de entrada administrada por Terraform")
    from_port   = number
    to_port     = number
    protocol    = optional(string, "tcp")
    cidr_blocks = list(string)
  }))
  nullable = false

  default = [
    {
      description = "HTTPS desde redes corporativas privadas"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["10.0.0.0/8"]
    }
  ]

  validation {
    condition = (
      length(var.ingress_rules) > 0 &&
      alltrue([
        for rule in var.ingress_rules :
        length(trimspace(rule.description)) > 0 &&
        length(rule.cidr_blocks) > 0
      ])
    )
    error_message = "ingress_rules no puede estar vacio y cada regla debe tener descripcion y al menos un CIDR de origen."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      alltrue([
        for cidr in rule.cidr_blocks :
        can(cidrnetmask(cidr)) && cidr != "0.0.0.0/0"
      ])
    ])
    error_message = "Los origenes de ingress deben ser CIDR IPv4 validos y no pueden incluir 0.0.0.0/0."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      !contains(["tcp", "6"], lower(rule.protocol)) || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "Para reglas TCP, from_port y to_port deben estar entre 1 y 65535, y to_port debe ser mayor o igual que from_port."
  }
}

variable "egress_rules" {
  description = "Reglas de salida explicitas del grupo de seguridad, con destinos CIDR y puertos declarados por regla."
  type = list(object({
    description = optional(string, "Regla de salida administrada por Terraform")
    from_port   = number
    to_port     = number
    protocol    = optional(string, "tcp")
    cidr_blocks = list(string)
  }))
  nullable = false

  default = [
    {
      description = "HTTPS saliente hacia servicios externos"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  validation {
    condition = (
      length(var.egress_rules) > 0 &&
      alltrue([
        for rule in var.egress_rules :
        length(trimspace(rule.description)) > 0 &&
        length(rule.cidr_blocks) > 0
      ])
    )
    error_message = "egress_rules no puede estar vacio y cada regla debe tener descripcion y al menos un CIDR de destino."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      alltrue([
        for cidr in rule.cidr_blocks :
        can(cidrnetmask(cidr))
      ])
    ])
    error_message = "Todos los destinos de egress_rules deben ser CIDR IPv4 validos."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      !contains(["tcp", "6"], lower(rule.protocol)) || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "Para reglas TCP, from_port y to_port deben estar entre 1 y 65535, y to_port debe ser mayor o igual que from_port."
  }
}

variable "ami_id" {
  description = "Identificador de la AMI aprobada para las instancias del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    error_message = "ami_id debe tener el formato ami- seguido de entre 8 y 17 caracteres hexadecimales en minuscula."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 permitido para la plantilla de lanzamiento."
  type        = string
  nullable    = false
  default     = "t3.micro"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "instance_type debe ser uno de los tipos aprobados: t3.micro, t3.small o t3.medium."
  }
}

variable "capacity" {
  description = "Limites y capacidad deseada del grupo de Auto Scaling."
  type = object({
    min_size         = number
    desired_capacity = number
    max_size         = number
  })
  nullable = false

  default = {
    min_size         = 2
    desired_capacity = 2
    max_size         = 4
  }

  validation {
    condition = (
      alltrue([
        for value in values(var.capacity) :
        value >= 0 && value == floor(value)
      ]) &&
      var.capacity.min_size <= var.capacity.desired_capacity &&
      var.capacity.desired_capacity <= var.capacity.max_size
    )
    error_message = "capacity debe usar enteros no negativos y cumplir min_size <= desired_capacity <= max_size."
  }
}

variable "target_cpu_utilization" {
  description = "Porcentaje promedio de CPU que la politica de Target Tracking intentara mantener."
  type        = number
  nullable    = false
  default     = 60

  validation {
    condition     = var.target_cpu_utilization > 0 && var.target_cpu_utilization <= 100
    error_message = "target_cpu_utilization debe ser mayor que 0 y menor o igual que 100."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes aplicadas a los recursos y propagadas a las instancias del grupo de Auto Scaling."
  type        = map(string)
  nullable    = false

  default = {
    ManagedBy = "Terraform"
    Service   = "notifications"
  }

  validation {
    condition = (
      length(var.common_tags) > 0 &&
      alltrue([
        for key, value in var.common_tags :
        length(trimspace(key)) > 0 && length(trimspace(value)) > 0
      ])
    )
    error_message = "common_tags debe contener al menos una etiqueta y todas sus claves y valores deben ser cadenas no vacias."
  }
}