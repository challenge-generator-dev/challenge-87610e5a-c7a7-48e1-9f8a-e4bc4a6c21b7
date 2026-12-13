variable "autoscaling_group_name" {
  description = "Nombre del Auto Scaling Group del servicio de notificaciones sobre el que se aplica la politica de escalado por seguimiento de objetivo."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.autoscaling_group_name)) > 0
    error_message = "autoscaling_group_name no puede estar vacio ni contener unicamente espacios; debe identificar el grupo de computo del servicio de notificaciones."
  }
}

variable "target_cpu_utilization" {
  description = "Porcentaje objetivo promedio de utilizacion de CPU que la politica TargetTrackingScaling debe mantener en el Auto Scaling Group."
  type        = number
  nullable    = false
  default     = 50

  validation {
    condition     = var.target_cpu_utilization >= 10 && var.target_cpu_utilization <= 90
    error_message = "target_cpu_utilization debe ser un numero entre 10 y 90 para mantener un margen operativo seguro: valores menores provocan sobreaprovisionamiento y valores mayores degradan la capacidad de respuesta."
  }
}