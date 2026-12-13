# Entradas del modulo de subredes. La topologia se recibe como un mapa para que
# cada entrada produzca exactamente una subred privada en subnets.tf; las
# validaciones fallan durante el plan antes de que el proveedor AWS reciba una
# configuracion ambigua, vacia o concentrada en una sola zona.

variable "vpc_id" {
  description = "Identificador de la VPC donde se crearan las subredes privadas del servicio de notificaciones."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0
    error_message = "vpc_id no puede estar vacio; debe referenciar la VPC entregada por el modulo network."
  }
}

variable "private_subnets" {
  description = "Mapa de subredes privadas. Cada clave identifica una subred y su valor define cidr_block y availability_zone dentro de la VPC."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  nullable = false

  validation {
    condition     = length(var.private_subnets) > 0
    error_message = "private_subnets debe declarar al menos una subred privada para el servicio de notificaciones."
  }

  validation {
    condition = alltrue([
      for subnet_key, subnet in var.private_subnets :
      length(trimspace(subnet_key)) > 0 &&
      length(trimspace(subnet.cidr_block)) > 0 &&
      length(trimspace(subnet.availability_zone)) > 0
    ])
    error_message = "Cada entrada de private_subnets debe tener una clave, un cidr_block y una availability_zone no vacios."
  }

  validation {
    condition = length(distinct([
      for subnet in values(var.private_subnets) : subnet.availability_zone
    ])) == length(var.private_subnets)
    error_message = "Las subredes privadas deben usar zonas de disponibilidad distintas; no se permiten availability_zone duplicadas."
  }

  validation {
    condition = alltrue([
      for subnet in values(var.private_subnets) :
      can(cidrhost(subnet.cidr_block, 0))
    ])
    error_message = "Cada cidr_block de private_subnets debe ser un bloque CIDR IPv4 valido, por ejemplo 10.20.1.0/24."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de servicio, ambiente y propiedad que se combinan con las etiquetas especificas de cada subred."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for tag_key in keys(var.common_tags) : length(trimspace(tag_key)) > 0
    ])
    error_message = "Las claves de common_tags no pueden estar vacias para conservar una convencion de etiquetado consistente."
  }
}