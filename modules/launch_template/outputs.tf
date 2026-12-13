output "launch_template_id" {
  description = "Identificador de la plantilla de lanzamiento que se inyecta en el grupo de Auto Scaling."
  value       = aws_launch_template.notifications.id
}

output "latest_version" {
  description = "Version mas reciente de la plantilla; el grupo de Auto Scaling la usa para fijar el despliegue."
  value       = aws_launch_template.notifications.latest_version
}

output "launch_template_name" {
  description = "Nombre asignado a la plantilla para facilitar su identificacion en la consola y en auditorias."
  value       = aws_launch_template.notifications.name
}

output "launch_template_arn" {
  description = "ARN de la plantilla de lanzamiento para trazabilidad e integraciones que requieran el recurso completo."
  value       = aws_launch_template.notifications.arn
}