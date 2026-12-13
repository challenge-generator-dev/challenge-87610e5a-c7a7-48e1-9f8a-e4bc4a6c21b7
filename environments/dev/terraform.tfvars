# Valores no sensibles para el despliegue de desarrollo en us-east-1.
project             = "pragma"
environment         = "dev"
expected_account_id = "123456789012"

vpc_cidr = "10.20.0.0/16"

# Dos subredes privadas en zonas de disponibilidad independientes.
private_subnets = {
  private_a = {
    cidr_block        = "10.20.11.0/24"
    availability_zone = "us-east-1a"
  }
  private_b = {
    cidr_block        = "10.20.12.0/24"
    availability_zone = "us-east-1b"
  }
}

common_tags = {
  Service     = "notifications"
  Environment = "dev"
  Owner       = "platform-engineering@example.invalid"
  ManagedBy   = "Terraform"
  CostCenter  = "CC-NOTIF-DEV"
}

# El trafico de aplicacion solo se acepta desde la red privada del entorno.
ingress_rules = [
  {
    description = "Trafico HTTP interno hacia el servicio de notificaciones"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["10.20.0.0/16"]
  }
]

# La salida se declara de forma explicita y limitada a HTTPS.
egress_rules = [
  {
    description = "Salida HTTPS hacia dependencias externas"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
]

# Identificadores ficticios: no contienen credenciales ni datos de una cuenta real.
ami_id        = "ami-0123456789abcdef0"
instance_type = "t3.micro"

capacity = {
  min_size         = 2
  desired_capacity = 2
  max_size         = 4
}

target_cpu_utilization = 60