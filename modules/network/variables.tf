variable "vpc_cidr" {
  description = <<-EOT
    Bloque CIDR IPv4 que se asignara a la VPC del servicio de notificaciones.
    Debe ser un CIDR valido y su prefijo debe estar entre /16 y /24 para
    reservar espacio suficiente sin aceptar rangos excesivamente amplios.
  EOT

  type     = string
  nullable = false

  validation {
    condition = (
      can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", var.vpc_cidr)) &&
      can(cidrnetmask(var.vpc_cidr))
    )

    error_message = "vpc_cidr debe ser un CIDR IPv4 valido en notacion CIDR, por ejemplo 10.20.0.0/16; no se admiten direcciones IPv6 ni valores sin prefijo."
  }

  validation {
    condition = (
      try(tonumber(element(split("/", var.vpc_cidr), 1)), -1) >= 16 &&
      try(tonumber(element(split("/", var.vpc_cidr), 1)), -1) <= 24
    )

    error_message = "El prefijo de vpc_cidr debe estar entre /16 y /24, ambos incluidos; use un rango acorde con la capacidad requerida por el servicio."
  }
}

variable "name_prefix" {
  description = <<-EOT
    Prefijo comun para nombrar los recursos de red del servicio. Debe ser
    estable entre ejecuciones y suficientemente especifico para distinguir el
    proyecto y el ambiente sin incrustar credenciales ni datos sensibles.
  EOT

  type     = string
  nullable = false

  validation {
    condition = (
      length(trimspace(var.name_prefix)) >= 3 &&
      length(trimspace(var.name_prefix)) <= 64
    )

    error_message = "name_prefix debe contener entre 3 y 64 caracteres utiles, sin contar espacios iniciales o finales."
  }
}

variable "common_tags" {
  description = <<-EOT
    Mapa de etiquetas corporativas que se combinara con las etiquetas propias
    de cada recurso de red. Permite conservar de forma consistente la
    trazabilidad de servicio, ambiente y propiedad en todos los ambientes.
  EOT

  type     = map(string)
  default  = {}
  nullable = false

  validation {
    condition = alltrue([
      for tag_key, tag_value in var.common_tags :
      length(trimspace(tag_key)) > 0 && length(trimspace(tag_value)) > 0
    ])

    error_message = "common_tags no puede contener claves ni valores vacios o compuestos unicamente por espacios."
  }
}