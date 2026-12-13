output "vpc_id" {
  description = "Identificador de la VPC que aloja el servicio de notificaciones."
  value       = module.network.vpc_id
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas distribuidas entre zonas de disponibilidad."
  value       = module.subnets.private_subnet_ids
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad aplicado al computo del servicio."
  value       = module.security_group.security_group_id
}

output "launch_template_id" {
  description = "Identificador de la plantilla de lanzamiento utilizada por el grupo de Auto Scaling."
  value       = module.launch_template.launch_template_id
}

output "autoscaling_group_name" {
  description = "Nombre del grupo de Auto Scaling del servicio de notificaciones."
  value       = module.autoscaling_group.autoscaling_group_name
}

output "policy_arn" {
  description = "ARN de la politica de escalado por seguimiento de utilizacion de CPU."
  value       = module.autoscaling_policy.policy_arn
}

output "account_id" {
  description = "Cuenta de AWS validada mediante la identidad efectiva de STS."
  value       = module.foundation.account_id
}