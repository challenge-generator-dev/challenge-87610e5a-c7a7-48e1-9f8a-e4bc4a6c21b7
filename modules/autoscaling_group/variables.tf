variable "capacity" {
  description = "Capacidad minima, deseada y maxima del grupo de Auto Scaling del servicio de notificaciones."
  type = object({
    min_size         = number
    desired_capacity = number
    max_size         = number
  })
  nullable = false

  validation {
    condition = (
      var.capacity.min_size >= 0 &&
      var.capacity.desired_capacity >= 0 &&
      var.capacity.max_size >= 0 &&
      floor(var.capacity.min_size) == var.capacity.min_size &&
      floor(var.capacity.desired_capacity) == var.capacity.desired_capacity &&
      floor(var.capacity.max_size) == var.capacity.max_size
    )
    error_message = "Los limites de capacidad deben ser numeros enteros no negativos."
  }

  validation {
    condition = (
      var.capacity.min_size <= var.capacity.desired_capacity &&
      var.capacity.desired_capacity <= var.capacity.max_size
    )
    error_message = "La capacidad debe cumplir min_size <= desired_capacity <= max_size."
  }
}

variable "private_subnet_ids" {
  description = "Subredes privadas en zonas de disponibilidad distintas donde se distribuiran las instancias."
  type        = list(string)
  nullable    = false

  validation {
    condition = (
      length(var.private_subnet_ids) >= 2 &&
      length(distinct(var.private_subnet_ids)) == length(var.private_subnet_ids)
    )
    error_message = "private_subnet_ids debe contener al menos dos identificadores de subred distintos, sin duplicados."
  }

  validation {
    condition = alltrue([
      for subnet_id in var.private_subnet_ids : length(trimspace(subnet_id)) > 0
    ])
    error_message = "Todos los identificadores de subred deben ser cadenas no vacias."
  }
}

variable "launch_template_id" {
  description = "Identificador de la plantilla de lanzamiento que define la configuracion de las instancias."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.launch_template_id)) > 0
    error_message = "launch_template_id no puede estar vacio."
  }
}

variable "launch_template_version" {
  description = "Version de la plantilla de lanzamiento que utilizara el grupo de Auto Scaling."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.launch_template_version)) > 0
    error_message = "launch_template_version no puede estar vacio."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de proyecto, ambiente y propiedad que se propagan al grupo y a sus instancias."
  type        = map(string)
  default     = {}
  nullable    = false
}