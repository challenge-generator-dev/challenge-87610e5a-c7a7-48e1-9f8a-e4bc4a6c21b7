# Contrato de entrada del grupo de seguridad del servicio de notificaciones.
# Las reglas se reciben de forma explicita para que la red no dependa de las
# reglas permisivas que AWS crea cuando un grupo de seguridad no las declara.
variable "vpc_id" {
  description = "Identificador de la VPC donde se creara el grupo de seguridad del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = trimspace(var.vpc_id) != ""
    error_message = "vpc_id no puede estar vacio; debe identificar la VPC del servicio de notificaciones."
  }
}

variable "ingress_rules" {
  description = "Reglas de entrada IPv4 explicitas. Cada regla debe declarar descripcion, puertos, protocolo y al menos un CIDR de origen."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  nullable = false
  default  = []

  validation {
    condition     = length(var.ingress_rules) > 0
    error_message = "ingress_rules debe contener al menos una regla explicita; una lista vacia dejaria el acceso de entrada sin definir."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      trimspace(rule.description) != "" && trimspace(rule.protocol) != ""
    ])
    error_message = "Cada regla de entrada debe incluir una descripcion y un protocolo no vacios."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules : (
        length(rule.cidr_blocks) > 0 &&
        alltrue([
          for cidr in rule.cidr_blocks : can(cidrnetmask(cidr))
        ]) &&
        !contains(rule.cidr_blocks, "0.0.0.0/0")
      )
    ])
    error_message = "Las reglas de entrada requieren CIDR IPv4 validos y no permiten 0.0.0.0/0 como origen."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      lower(trimspace(rule.protocol)) != "tcp" || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "En reglas TCP de entrada, from_port y to_port deben estar entre 1 y 65535, con from_port menor o igual que to_port."
  }
}

variable "egress_rules" {
  description = "Reglas de salida IPv4 explicitas. Se declaran aparte de las de entrada para evitar depender de una regla de salida implicita."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  nullable = false
  default  = []

  validation {
    condition     = length(var.egress_rules) > 0
    error_message = "egress_rules debe contener al menos una regla explicita de salida."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      trimspace(rule.description) != "" && trimspace(rule.protocol) != ""
    ])
    error_message = "Cada regla de salida debe incluir una descripcion y un protocolo no vacios."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules : (
        length(rule.cidr_blocks) > 0 &&
        alltrue([
          for cidr in rule.cidr_blocks : can(cidrnetmask(cidr))
        ])
      )
    ])
    error_message = "Las reglas de salida requieren al menos un destino y todos los CIDR deben ser IPv4 validos."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      lower(trimspace(rule.protocol)) != "tcp" || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "En reglas TCP de salida, from_port y to_port deben estar entre 1 y 65535, con from_port menor o igual que to_port."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de servicio, ambiente y propiedad que se combinan con la etiqueta Name del grupo de seguridad."
  type        = map(string)
  nullable    = false
  default     = {}
}