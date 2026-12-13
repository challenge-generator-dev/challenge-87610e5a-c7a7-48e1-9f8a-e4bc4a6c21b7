locals {
  private_subnet_azs = [
    for subnet in var.private_subnets : subnet.availability_zone
  ]

  private_subnets_have_unique_azs = (
    length(local.private_subnet_azs) == length(distinct(local.private_subnet_azs))
  )

  private_subnet_cidrs_are_valid = alltrue([
    for subnet in var.private_subnets : can(cidrnetmask(subnet.cidr_block))
  ])
}

resource "aws_subnet" "notifications" {
  # TODO(reto): implementa este bloque
}