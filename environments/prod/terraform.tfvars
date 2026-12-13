# Valores no sensibles para produccion. Los secretos se inyectan fuera del repositorio.
project_name        = "pragma"
environment         = "prod"
expected_account_id = "210987654321"

vpc_cidr = "10.40.0.0/16"

# Tres subredes privadas distribuidas entre zonas de disponibilidad distintas.
private_subnets = [
  {
    cidr_block        = "10.40.11.0/24"
    availability_zone = "us-east-1a"
  },
  {
    cidr_block        = "10.40.12.0/24"
    availability_zone = "us-east-1b"
  },
  {
    cidr_block        = "10.40.13.0/24"
    availability_zone = "us-east-1c"
  }
]

common_tags = {
  Service     = "notifications"
  Environment = "prod"
  Owner       = "platform-operations@example.invalid"
  ManagedBy   = "Terraform"
  CostCenter  = "CC-NOTIF-PROD-001"
}

# El servicio permanece privado: ningun origen de Internet se admite en ingress.
ingress_rules = [
  {
    description = "Trafico HTTP interno hacia el servicio de notificaciones"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["10.40.0.0/16"]
  }
]

# Regla de salida explicita para integraciones externas sobre HTTPS.
egress_rules = [
  {
    description = "Salida HTTPS hacia dependencias externas"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
]

# AMI y cuenta ficticias usadas como contrato de configuracion del ejercicio.
ami_id        = "ami-0fedcba9876543210"
instance_type = "t3.small"

min_size         = 3
desired_capacity = 3
max_size         = 12

target_cpu_utilization = 55