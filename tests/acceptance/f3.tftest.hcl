terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

mock_provider "aws" {}

run "plantilla_con_imdsv2_obligatorio" {
  command = plan

  module {
    source = "../../modules/launch_template"
  }

  variables {
    ami_id             = "ami-0123456789abcdef0"
    instance_type      = "t3.small"
    security_group_ids = ["sg-012345"]
  }

  assert {
    condition     = aws_launch_template.notifications.image_id == "ami-0123456789abcdef0"
    error_message = "La plantilla debe usar la AMI solicitada."
  }

  assert {
    condition     = aws_launch_template.notifications.instance_type == "t3.small"
    error_message = "La plantilla debe usar el tipo de instancia solicitado."
  }

  assert {
    condition     = contains(tolist(aws_launch_template.notifications.vpc_security_group_ids), "sg-012345")
    error_message = "La plantilla debe asociar el grupo de seguridad recibido."
  }

  assert {
    condition     = aws_launch_template.notifications.metadata_options[0].http_tokens == "required"
    error_message = "La plantilla debe exigir IMDSv2 con http_tokens = required."
  }

  assert {
    condition     = aws_launch_template.notifications.metadata_options[0].http_endpoint == "enabled"
    error_message = "La plantilla debe mantener habilitado el endpoint de metadatos."
  }

  assert {
    condition = alltrue([
      for interface in aws_launch_template.notifications.network_interfaces :
      interface.associate_public_ip_address != true
    ])
    error_message = "La plantilla no debe asociar direcciones IP publicas a las instancias."
  }
}

run "ami_con_formato_invalido" {
  command = plan

  module {
    source = "../../modules/launch_template"
  }

  variables {
    ami_id             = "ami-notificaciones"
    instance_type      = "t3.small"
    security_group_ids = ["sg-012345"]
  }

  expect_failures = [aws_launch_template.notifications]
}

run "tipo_de_instancia_no_permitido" {
  command = plan

  module {
    source = "../../modules/launch_template"
  }

  variables {
    ami_id             = "ami-0123456789abcdef0"
    instance_type      = "m5.large"
    security_group_ids = ["sg-012345"]
  }

  expect_failures = [aws_launch_template.notifications]
}

run "asg_multiaz_con_capacidad_valida" {
  command = plan

  module {
    source = "../../modules/autoscaling_group"
  }

  variables {
    private_subnet_ids      = ["subnet-a", "subnet-b"]
    launch_template_id      = "lt-012345"
    launch_template_version = "1"
    capacity = {
      min_size         = 1
      desired_capacity = 2
      max_size         = 4
    }
  }

  assert {
    condition = (
      length(tolist(aws_autoscaling_group.notifications.vpc_zone_identifier)) == 2 &&
      contains(tolist(aws_autoscaling_group.notifications.vpc_zone_identifier), "subnet-a") &&
      contains(tolist(aws_autoscaling_group.notifications.vpc_zone_identifier), "subnet-b")
    )
    error_message = "El grupo debe distribuirse entre las dos subredes privadas recibidas."
  }

  assert {
    condition     = aws_autoscaling_group.notifications.launch_template[0].id == "lt-012345"
    error_message = "El grupo debe usar la plantilla de lanzamiento indicada."
  }

  assert {
    condition     = aws_autoscaling_group.notifications.launch_template[0].version == "1"
    error_message = "El grupo debe fijar la version de la plantilla indicada."
  }

  assert {
    condition = (
      aws_autoscaling_group.notifications.min_size == 1 &&
      aws_autoscaling_group.notifications.desired_capacity == 2 &&
      aws_autoscaling_group.notifications.max_size == 4
    )
    error_message = "El grupo debe respetar la capacidad minima, deseada y maxima recibida."
  }

  assert {
    condition     = aws_autoscaling_group.notifications.health_check_type == "EC2"
    error_message = "El grupo debe usar health check de tipo EC2."
  }

  assert {
    condition = (
      length(aws_autoscaling_group.notifications.tag) > 0 &&
      alltrue([for tag in aws_autoscaling_group.notifications.tag : tag.propagate_at_launch])
    )
    error_message = "Las etiquetas del grupo deben propagarse a las instancias lanzadas."
  }
}

run "capacidad_deseada_fuera_de_limites" {
  command = plan

  module {
    source = "../../modules/autoscaling_group"
  }

  variables {
    private_subnet_ids      = ["subnet-a", "subnet-b"]
    launch_template_id      = "lt-012345"
    launch_template_version = "1"
    capacity = {
      min_size         = 3
      desired_capacity = 2
      max_size         = 4
    }
  }

  expect_failures = [aws_autoscaling_group.notifications]
}

run "menos_de_dos_subredes_privadas" {
  command = plan

  module {
    source = "../../modules/autoscaling_group"
  }

  variables {
    private_subnet_ids      = ["subnet-a"]
    launch_template_id      = "lt-012345"
    launch_template_version = "1"
    capacity = {
      min_size         = 1
      desired_capacity = 2
      max_size         = 4
    }
  }

  expect_failures = [aws_autoscaling_group.notifications]
}