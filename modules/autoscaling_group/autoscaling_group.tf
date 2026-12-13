locals {
  capacity_is_non_negative = (
    var.capacity.min_size >= 0 &&
    var.capacity.desired_capacity >= 0 &&
    var.capacity.max_size >= 0
  )

  capacity_is_ordered = (
    var.capacity.min_size <= var.capacity.desired_capacity &&
    var.capacity.desired_capacity <= var.capacity.max_size
  )

  capacity_is_valid = local.capacity_is_non_negative && local.capacity_is_ordered

  distinct_private_subnet_ids = distinct(var.private_subnet_ids)
  has_multi_az_capacity       = length(local.distinct_private_subnet_ids) >= 2

  instance_tags = {
    Name      = "notifications-service"
    Service   = "notifications"
    ManagedBy = "terraform"
  }
}

resource "aws_autoscaling_group" "notifications" {
  # TODO(reto): implementa este bloque
}