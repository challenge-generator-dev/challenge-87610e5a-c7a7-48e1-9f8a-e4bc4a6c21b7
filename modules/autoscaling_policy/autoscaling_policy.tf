locals {
  policy_name = "${var.autoscaling_group_name}-cpu-target-tracking"
}

resource "aws_autoscaling_policy" "notifications" {
  name                   = local.policy_name
  autoscaling_group_name = var.autoscaling_group_name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    target_value = var.target_cpu_utilization

    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
  }

  lifecycle {
    precondition {
      condition     = try(var.target_cpu_utilization > 0 && var.target_cpu_utilization <= 100, false)
      error_message = "El objetivo de utilizacion de CPU debe ser mayor que 0 y menor o igual que 100."
    }

    precondition {
      condition     = try(length(trimspace(var.autoscaling_group_name)) > 0, false)
      error_message = "El nombre del Auto Scaling Group no puede estar vacio."
    }
  }
}