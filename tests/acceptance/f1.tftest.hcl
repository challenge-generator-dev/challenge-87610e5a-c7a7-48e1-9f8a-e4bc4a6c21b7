terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

# Camino feliz y validacion de cuenta: no requieren credenciales ni red.
mock_provider "aws" {
  alias = "mock"

  mock_data "aws_caller_identity" {
    defaults = {
      account_id = "123456789012"
      arn        = "arn:aws:sts::123456789012:assumed-role/deployment/terraform"
      user_id    = "AROATEST"
    }
  }
}

# Entorno sin credenciales: se fuerza un endpoint local para que el fallo sea
# determinista y nunca dependa de metadata services o credenciales del host.
provider "aws" {
  alias                       = "sin_credenciales"
  region                      = "us-east-1"
  access_key                  = ""
  secret_key                  = ""
  token                       = ""
  shared_config_files         = []
  shared_credentials_files    = []
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = false
  skip_region_validation      = true
  ec2_metadata_service_endpoint = "http://127.0.0.1:1"
  max_retries                 = 0

  endpoints {
    sts = "http://127.0.0.1:1"
  }
}

# Credenciales estaticas ficticias y STS local cerrado: el proveedor queda
# configurado y la lectura de identidad falla sin salir de la maquina.
provider "aws" {
  alias                       = "sts_no_disponible"
  region                      = "us-east-1"
  access_key                  = "AKIATESTONLY"
  secret_key                  = "test-secret-key"
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  skip_region_validation      = true
  max_retries                 = 0

  endpoints {
    sts = "http://127.0.0.1:1"
  }
}

run "identidad_y_cuenta_validas" {
  command = plan

  module {
    source = "../../modules/foundation"
  }

  providers = {
    aws = aws.mock
  }

  variables {
    expected_account_id = "123456789012"
  }

  assert {
    condition     = output.account_id == "123456789012"
    error_message = "account_id debe corresponder a la identidad devuelta por STS."
  }

  assert {
    condition     = output.arn == "arn:aws:sts::123456789012:assumed-role/deployment/terraform"
    error_message = "arn debe publicarse exactamente como lo devolvio STS."
  }

  assert {
    condition     = output.user_id == "AROATEST"
    error_message = "user_id debe publicarse exactamente como lo devolvio STS."
  }
}

run "credenciales_aws_ausentes" {
  command = plan

  module {
    source = "../../modules/foundation"
  }

  providers = {
    aws = aws.sin_credenciales
  }

  variables {
    expected_account_id = "123456789012"
  }

  expect_failures = [
    data.aws_caller_identity.current
  ]
}

run "cuenta_aws_distinta" {
  command = plan

  module {
    source = "../../modules/foundation"
  }

  providers = {
    aws = aws.mock
  }

  variables {
    expected_account_id = "123456789012"
  }

  override_data {
    target = data.aws_caller_identity.current
    values = {
      account_id = "999999999999"
      arn        = "arn:aws:sts::999999999999:assumed-role/deployment/terraform"
      user_id    = "AROATEST"
    }
  }

  expect_failures = [
    data.aws_caller_identity.current
  ]
}

run "sts_no_disponible" {
  command = plan

  module {
    source = "../../modules/foundation"
  }

  providers = {
    aws = aws.sts_no_disponible
  }

  variables {
    expected_account_id = "123456789012"
  }

  expect_failures = [
    data.aws_caller_identity.current
  ]
}