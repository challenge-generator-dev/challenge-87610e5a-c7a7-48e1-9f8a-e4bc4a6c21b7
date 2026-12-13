# Salidas de subredes. Los identificadores se obtienen del recurso
# aws_subnet.notifications declarado en subnets.tf; no se duplica la topologia
# ni se generan valores alternativos. La lista alimenta el Auto Scaling Group y
# el mapa conserva la correspondencia entre zona de disponibilidad e ID.

output "private_subnet_ids" {
  description = "Lista de identificadores de las subredes privadas, lista para distribuir el Auto Scaling Group entre las zonas declaradas."
  value       = [for subnet in values(aws_subnet.notifications) : subnet.id]
}

output "private_subnet_ids_by_availability_zone" {
  description = "Mapa indexado por availability_zone con el identificador de la subred privada correspondiente; las validaciones garantizan una subred por zona."
  value = {
    for subnet in values(aws_subnet.notifications) :
    subnet.availability_zone => subnet.id
  }
}