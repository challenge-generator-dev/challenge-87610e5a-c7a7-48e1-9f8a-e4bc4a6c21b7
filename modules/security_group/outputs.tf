# El identificador es la unica referencia necesaria para asociar el grupo de
# seguridad a la plantilla de lanzamiento. Las reglas permanecen encapsuladas
# dentro del modulo y no se exponen como parte de su contrato publico.
output "security_group_id" {
  description = "ID del grupo de seguridad de notificaciones. Debe entregarse en security_group_ids del modulo launch_template para que las instancias se creen con esta politica de red."
  value       = aws_security_group.notifications.id
  sensitive   = false
}

output "security_group_arn" {
  description = "ARN del grupo de seguridad para trazabilidad y auditoria. No sustituye al identificador que consume la plantilla de lanzamiento."
  value       = aws_security_group.notifications.arn
  sensitive   = false
}