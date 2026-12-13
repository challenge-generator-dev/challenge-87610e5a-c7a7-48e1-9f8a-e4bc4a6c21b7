output "policy_arn" {
  description = "ARN de la politica de escalado por seguimiento de utilizacion de CPU."
  value       = aws_autoscaling_policy.notifications.arn
}

output "policy_name" {
  description = "Nombre de la politica asociada al Auto Scaling Group."
  value       = aws_autoscaling_policy.notifications.name
}