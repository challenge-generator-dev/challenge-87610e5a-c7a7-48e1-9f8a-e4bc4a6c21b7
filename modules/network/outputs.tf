# Salidas del modulo de red. Unicamente exponen atributos del recurso
# aws_vpc.notifications definido en vpc.tf; los modulos de subredes, seguridad
# y computo consumen estos valores en lugar de reconstruir identificadores o
# repetir el bloque CIDR de la VPC del servicio de notificaciones.

output "vpc_id" {
  description = "Identificador de la VPC de notificaciones, usado para asociar subredes privadas y grupos de seguridad dentro de la misma red."
  value       = aws_vpc.notifications.id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR IPv4 de la VPC, usado para derivar las subredes privadas y acotar las reglas de red de minimo privilegio."
  value       = aws_vpc.notifications.cidr_block
}