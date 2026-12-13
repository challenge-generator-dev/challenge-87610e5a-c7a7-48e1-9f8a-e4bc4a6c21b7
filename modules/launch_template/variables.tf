# Contrato de entrada para una plantilla de lanzamiento sin direcciones IP
# publicas. La asociacion de red e IMDSv2 se resuelven en el recurso dueno de
# esta capacidad; aqui solo se validan los parametros que recibe el modulo.
variable "ami_id" {
  description = "Identificador de la imagen de maquina de Amazon que usaran las instancias del servicio de notificaciones."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^ami-", var.ami_id))
    error_message = "ami_id debe ser un identificador de AMI valido y comenzar con el prefijo ami-."
  }
}

variable "instance_type" {
  description = "Tipo de instancia aprobado para el servicio. Se limita a la familia t3 en los tamanos micro, small y medium."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "instance_type debe ser uno de los valores aprobados: t3.micro, t3.small o t3.medium."
  }
}

variable "security_group_ids" {
  description = "Lista de grupos de seguridad que se asociaran a la interfaz de red de cada instancia creada desde la plantilla."
  type        = list(string)
  nullable    = false
  default     = []

  validation {
    condition     = length(var.security_group_ids) > 0
    error_message = "security_group_ids debe contener al menos un grupo de seguridad; no se permite lanzar instancias sin una politica de red explicita."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de proyecto, ambiente y propiedad que se aplican a la plantilla y se propagan a las instancias."
  type        = map(string)
  nullable    = false
  default     = {}
}