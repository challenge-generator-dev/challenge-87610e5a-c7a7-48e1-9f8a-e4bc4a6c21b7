output "autoscaling_group_name" {
  description = "Nombre del grupo de Auto Scaling requerido por la politica de escalado y por las consultas operativas."
  value       = aws_autoscaling_group.notifications.name
}

output "arn" {
  description = "ARN del grupo de Auto Scaling para integraciones, permisos y trazabilidad del servicio."
  value       = aws_autoscaling_group.notifications.arn
}

output "autoscaling_group_id" {
  description = "Identificador del grupo de Auto Scaling, util para referencias externas que no requieran su ARN."
  value       = aws_autoscaling_group.notifications.id
}

output "autoscaling_group_availability_zones" {
  description = "Zonas de disponibilidad efectivamente asociadas al grupo para comprobar su distribucion multi-AZ."
  value       = aws_autoscaling_group.notifications.availability_zones
}