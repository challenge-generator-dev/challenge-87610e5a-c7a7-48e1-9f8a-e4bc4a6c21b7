locals {
  vpc_prefix_length = try(tonumber(split("/", var.vpc_cidr)[1]), -1)
  vpc_cidr_is_valid = (
    can(cidrnetmask(var.vpc_cidr)) &&
    local.vpc_prefix_length >= 16 &&
    local.vpc_prefix_length <= 28
  )
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}