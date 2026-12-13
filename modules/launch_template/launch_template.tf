locals {
  # Las AMI de AWS usan el prefijo ami- seguido de 8 o 17 caracteres hexadecimales.
  ami_id_pattern  = "^ami-[0-9a-f]{8}([0-9a-f]{9})?$"
  ami_id_is_valid = can(regex(local.ami_id_pattern, var.ami_id))

  # Tipos aprobados para el servicio de notificaciones: familia burstable de uso general.
  allowed_instance_types   = ["t3.micro", "t3.small", "t3.medium"]
  instance_type_is_allowed = contains(local.allowed_instance_types, var.instance_type)
}

resource "aws_launch_template" "notifications" {
  # TODO(reto): implementa este bloque
}