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

run "vpc_valida_con_dns_y_etiquetas" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    vpc_cidr = "10.20.0.0/16"
    common_tags = {
      service     = "notifications"
      environment = "test"
    }
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe proponerse con el CIDR 10.20.0.0/16."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support == true && aws_vpc.notifications.enable_dns_hostnames == true
    error_message = "La VPC debe habilitar soporte DNS y nombres DNS."
  }

  assert {
    condition     = aws_vpc.notifications.tags["service"] == "notifications" && aws_vpc.notifications.tags["environment"] == "test"
    error_message = "La VPC debe conservar las etiquetas comunes del servicio y el ambiente."
  }
}

run "cidr_vpc_invalido" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
    common_tags = {
      service     = "notifications"
      environment = "test"
    }
  }

  expect_failures = [aws_vpc.notifications]
}

run "subredes_privadas_en_az_distintas" {
  command = plan

  module {
    source = "../../modules/subnets"
  }

  variables {
    vpc_id = "vpc-012345"
    common_tags = {
      service     = "notifications"
      environment = "test"
    }
    private_subnets = {
      "us-east-1a" = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
      }
      "us-east-1b" = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1b"
      }
    }
  }

  assert {
    condition     = length(aws_subnet.notifications) == 2
    error_message = "Deben proponerse exactamente dos subredes privadas."
  }

  assert {
    condition     = alltrue([for subnet in aws_subnet.notifications : subnet.vpc_id == "vpc-012345"])
    error_message = "Ambas subredes deben pertenecer a la VPC recibida."
  }

  assert {
    condition = (
      contains([for subnet in aws_subnet.notifications : subnet.cidr_block], "10.20.1.0/24") &&
      contains([for subnet in aws_subnet.notifications : subnet.cidr_block], "10.20.2.0/24")
    )
    error_message = "Las subredes deben conservar los CIDR declarados."
  }

  assert {
    condition = (
      contains([for subnet in aws_subnet.notifications : subnet.availability_zone], "us-east-1a") &&
      contains([for subnet in aws_subnet.notifications : subnet.availability_zone], "us-east-1b")
    )
    error_message = "Las subredes deben distribuirse entre us-east-1a y us-east-1b."
  }

  assert {
    condition     = alltrue([for subnet in aws_subnet.notifications : subnet.map_public_ip_on_launch == false])
    error_message = "Las subredes privadas no deben asignar IP publica al lanzar instancias."
  }
}

run "zona_de_disponibilidad_duplicada" {
  command = plan

  module {
    source = "../../modules/subnets"
  }

  variables {
    vpc_id = "vpc-012345"
    common_tags = {
      service     = "notifications"
      environment = "test"
    }
    private_subnets = {
      "app" = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
      }
      "data" = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1a"
      }
    }
  }

  expect_failures = [aws_subnet.notifications]
}

run "grupo_seguridad_con_ingress_restringido" {
  command = plan

  module {
    source = "../../modules/security_group"
  }

  variables {
    vpc_id = "vpc-012345"
    ingress_rules = [
      {
        description = "HTTPS interno del servicio"
        from_port   = 8443
        to_port     = 8443
        protocol    = "tcp"
        cidr_blocks = ["10.20.0.0/16"]
      }
    ]
    egress_rules = [
      {
        description = "Salida hacia la red privada"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["10.20.0.0/16"]
      }
    ]
  }

  assert {
    condition     = aws_security_group.notifications.vpc_id == "vpc-012345"
    error_message = "El grupo de seguridad debe crearse dentro de la VPC recibida."
  }

  assert {
    condition     = length(aws_security_group.notifications.ingress) == 1
    error_message = "El grupo debe contener unicamente la regla ingress declarada."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.notifications.ingress :
      rule.from_port == 8443 && rule.to_port == 8443 && rule.protocol == "tcp"
    ])
    error_message = "El ingress debe permitir TCP 8443."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.notifications.ingress :
      !contains(rule.cidr_blocks, "0.0.0.0/0")
    ])
    error_message = "El ingress no debe quedar abierto a 0.0.0.0/0."
  }

  assert {
    condition     = length(aws_security_group.notifications.egress) == 1
    error_message = "El grupo debe contener unicamente la regla egress declarada."
  }
}

run "ingress_abierto_a_internet_rechazado" {
  command = plan

  module {
    source = "../../modules/security_group"
  }

  variables {
    vpc_id = "vpc-012345"
    ingress_rules = [
      {
        description = "HTTPS expuesto a internet"
        from_port   = 8443
        to_port     = 8443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
    egress_rules = [
      {
        description = "Salida hacia la red privada"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["10.20.0.0/16"]
      }
    ]
  }

  expect_failures = [aws_security_group.notifications]
}

run "puerto_de_ingress_invalido" {
  command = plan

  module {
    source = "../../modules/security_group"
  }

  variables {
    vpc_id = "vpc-012345"
    ingress_rules = [
      {
        description = "Puerto fuera del rango TCP"
        from_port   = 70000
        to_port     = 70000
        protocol    = "tcp"
        cidr_blocks = ["10.20.0.0/16"]
      }
    ]
    egress_rules = [
      {
        description = "Salida hacia la red privada"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["10.20.0.0/16"]
      }
    ]
  }

  expect_failures = [aws_security_group.notifications]
}