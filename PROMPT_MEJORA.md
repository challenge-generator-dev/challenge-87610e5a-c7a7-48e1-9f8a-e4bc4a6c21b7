# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/foundation/identity.tf` — La pieza p1 (Integración con AWS STS y validación de la identidad y cuenta de despliegue, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/vpc.tf` — La pieza p2 (Diseño de una VPC con validación de CIDR y configuración DNS segura, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/subnets/subnets.tf` — La pieza p3 (Construcción declarativa de subredes privadas distribuidas entre zonas de disponibilidad, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/security_group/security_group.tf` — La pieza p4 (Definición y validación de reglas de red de mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/launch_template/launch_template.tf` — La pieza p5 (Definición de plantillas de lanzamiento seguras y parametrizables, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/autoscaling_group/autoscaling_group.tf` — La pieza p6 (Modelado de capacidad elástica y despliegue multi-AZ con invariantes verificables, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/autoscaling_group init -backend=false && terraform -chdir=modules/autoscaling_policy init -backend=false && terraform -chdir=modules/foundation init -backend=false && terraform -chdir=modules/launch_template init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/security_group init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/autoscaling_group validate && terraform -chdir=modules/autoscaling_policy validate && terraform -chdir=modules/foundation validate && terraform -chdir=modules/launch_template validate && terraform -chdir=modules/network validate && terraform -chdir=modules/security_group validate && terraform -chdir=modules/subnets validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e matriz-5)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración inicial de Terraform — objetivo: Configurar el entorno de Terraform para trabajar con AWS. — entregable (NO resolver): Configuración raíz de Terraform para AWS, versionada y sin credenciales embebidas, acompañada de un módulo foundation que valida la identidad y la cuenta AWS mediante una fuente de datos.
- Fase 2: Definición de la red — objetivo: Definir la red para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad. — entregable (NO resolver): Archivo de Terraform que define la red para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad.
- Fase 3: Aprovisionamiento del computo — objetivo: Aprovisionar los recursos de computo necesarios para el servicio de notificaciones. — entregable (NO resolver): Módulo de cómputo compuesto por plantilla de lanzamiento, grupo de autoescalado y política de escalado por CPU, cableado por la composición raíz con las salidas de red y verificado sin aprovisionamiento real.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: modules/foundation/identity.tf ===
# La identidad se lee una sola vez y se valida antes de exponer cualquier salida.
data "aws_caller_identity" "current" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/network/vpc.tf ===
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

// === ARCHIVO: modules/subnets/subnets.tf ===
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

// === ARCHIVO: modules/security_group/security_group.tf ===
locals {
  ingress_rules_normalized = [
    for rule in var.ingress_rules : {
      description = try(rule.description, null)
      protocol    = try(rule.protocol, null) != null ? lower(rule.protocol) : "tcp"
      from_port = (
        try(rule.from_port, null) != null ? rule.from_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      to_port = (
        try(rule.to_port, null) != null ? rule.to_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      cidr_blocks = (
        try(rule.cidr_blocks, null) != null ? rule.cidr_blocks :
        try(rule.cidr_block, null) != null ? [rule.cidr_block] :
        try(rule.cidr_ipv4, null) != null ? [rule.cidr_ipv4] : []
      )
      ipv6_cidr_blocks = (
        try(rule.ipv6_cidr_blocks, null) != null ? rule.ipv6_cidr_blocks :
        try(rule.cidr_ipv6, null) != null ? [rule.cidr_ipv6] : []
      )
      prefix_list_ids = try(rule.prefix_list_ids, null) != null ? rule.prefix_list_ids : []
      security_groups = try(rule.security_groups, null) != null ? rule.security_groups : []
    }
  ]

  egress_rules_normalized = [
    for rule in var.egress_rules : {
      description = try(rule.description, null)
      protocol = (
        try(rule.protocol, null) != null ? lower(rule.protocol) :
        (try(rule.port, null) != null || try(rule.from_port, null) != null) ? "tcp" : "-1"
      )
      from_port = (
        try(rule.from_port, null) != null ? rule.from_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      to_port = (
        try(rule.to_port, null) != null ? rule.to_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      cidr_blocks = (
        try(rule.cidr_blocks, null) != null ? rule.cidr_blocks :
        try(rule.cidr_block, null) != null ? [rule.cidr_block] :
        try(rule.cidr_ipv4, null) != null ? [rule.cidr_ipv4] : []
      )
      ipv6_cidr_blocks = (
        try(rule.ipv6_cidr_blocks, null) != null ? rule.ipv6_cidr_blocks :
        try(rule.cidr_ipv6, null) != null ? [rule.cidr_ipv6] : []
      )
      prefix_list_ids = try(rule.prefix_list_ids, null) != null ? rule.prefix_list_ids : []
      security_groups = try(rule.security_groups, null) != null ? rule.security_groups : []
    }
  ]

  ingress_rules_present = length(var.ingress_rules) > 0
  egress_rules_present  = length(var.egress_rules) > 0

  ingress_does_not_allow_world = alltrue([
    for rule in local.ingress_rules_normalized :
    !contains(rule.cidr_blocks, "0.0.0.0/0") &&
    !contains(rule.ipv6_cidr_blocks, "::/0")
  ])

  ingress_tcp_ports_are_valid = alltrue([
    for rule in local.ingress_rules_normalized :
    rule.from_port >= 1 &&
    rule.from_port <= 65535 &&
    rule.to_port >= 1 &&
    rule.to_port <= 65535 &&
    rule.from_port <= rule.to_port
    if contains(["tcp", "6"], rule.protocol)
  ])

  egress_tcp_ports_are_valid = alltrue([
    for rule in local.egress_rules_normalized :
    rule.from_port >= 1 &&
    rule.from_port <= 65535 &&
    rule.to_port >= 1 &&
    rule.to_port <= 65535 &&
    rule.from_port <= rule.to_port
    if contains(["tcp", "6"], rule.protocol)
  ])
}

resource "aws_security_group" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/launch_template/launch_template.tf ===
locals {
  # Las AMI de AWS usan el prefijo ami- seguido de 8 o 17 caracteres hexadecimales.
  ami_id_pattern  = "^ami-[0-9a-f]{8}([0-9a-f]{9})?$"
  ami_id_is_valid = can(regex(local.ami_id_pattern, var.ami_id))

  # Tipos aprobados para el servicio de notificaciones: familia burstable de uso general.
  allowed_instance_types   = ["t3.micro", "t3.small", "t3.medium"]
  instance_type_is_allowed = contains(local.allowed_instance_types, var.instance_type)
}

resource "aws_launch_template" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: modules/autoscaling_group/autoscaling_group.tf ===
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

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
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

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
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

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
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

// === ARCHIVO: modules/autoscaling_policy/autoscaling_policy.tf ===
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

// === ARCHIVO: modules/autoscaling_policy/outputs.tf ===
output "policy_arn" {
  description = "ARN de la politica de escalado por seguimiento de utilizacion de CPU."
  value       = aws_autoscaling_policy.notifications.arn
}

output "policy_name" {
  description = "Nombre de la politica asociada al Auto Scaling Group."
  value       = aws_autoscaling_policy.notifications.name
}

// === ARCHIVO: variables.tf ===
# Variables de entrada del modulo raiz. Los valores por ambiente se definen en
# environments/<ambiente>/terraform.tfvars; este archivo no contiene credenciales.

variable "project" {
  description = "Nombre corto del proyecto usado en nombres y etiquetas de los recursos."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{0,30}[a-z0-9]$", var.project))
    error_message = "project debe tener entre 2 y 32 caracteres, usar minusculas, numeros o guiones, y comenzar y terminar con un caracter alfanumerico."
  }
}

variable "environment" {
  description = "Nombre del ambiente desplegado, por ejemplo dev o prod."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,14}$", var.environment))
    error_message = "environment debe comenzar con una letra y contener unicamente minusculas, numeros o guiones, con un maximo de 15 caracteres."
  }
}

variable "aws_region" {
  description = "Region AWS del despliegue. Debe coincidir con la region configurada en providers.tf."
  type        = string
  nullable    = false
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]+$", var.aws_region))
    error_message = "aws_region debe tener un formato AWS valido, por ejemplo us-east-1 o eu-west-1."
  }
}

variable "expected_account_id" {
  description = "Cuenta AWS de 12 digitos autorizada para ejecutar el plan del ambiente."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[0-9]{12}$", var.expected_account_id))
    error_message = "expected_account_id debe contener exactamente 12 digitos, sin espacios ni guiones."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC del servicio de notificaciones."
  type        = string
  nullable    = false
  default     = "10.20.0.0/16"

  validation {
    condition = (
      can(cidrnetmask(var.vpc_cidr)) &&
      try(
        tonumber(split("/", var.vpc_cidr)[1]) >= 16 &&
        tonumber(split("/", var.vpc_cidr)[1]) <= 24,
        false
      )
    )
    error_message = "vpc_cidr debe ser un CIDR IPv4 valido con una mascara entre /16 y /24."
  }
}

variable "private_subnets" {
  description = "Mapa de subredes privadas. Cada entrada define su CIDR y una zona de disponibilidad; se requieren al menos dos AZ distintas."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  nullable = false

  default = {
    private-a = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "us-east-1a"
    }
    private-b = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "us-east-1b"
    }
  }

  validation {
    condition = (
      length(var.private_subnets) >= 2 &&
      alltrue([
        for name, subnet in var.private_subnets :
        length(trimspace(name)) > 0 &&
        can(cidrnetmask(subnet.cidr_block)) &&
        length(trimspace(subnet.availability_zone)) > 0
      ])
    )
    error_message = "private_subnets debe contener al menos dos entradas con nombre, CIDR IPv4 valido y zona de disponibilidad."
  }

  validation {
    condition = (
      length(distinct([
        for subnet in values(var.private_subnets) :
        subnet.availability_zone
      ])) == length(var.private_subnets)
    )
    error_message = "Cada subred privada debe estar en una zona de disponibilidad distinta para mantener la distribucion multi-AZ."
  }
}

variable "ingress_rules" {
  description = "Reglas de entrada del grupo de seguridad. Solo se admiten CIDR internos o corporativos; 0.0.0.0/0 no es valido para ingress."
  type = list(object({
    description = optional(string, "Regla de entrada administrada por Terraform")
    from_port   = number
    to_port     = number
    protocol    = optional(string, "tcp")
    cidr_blocks = list(string)
  }))
  nullable = false

  default = [
    {
      description = "HTTPS desde redes corporativas privadas"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["10.0.0.0/8"]
    }
  ]

  validation {
    condition = (
      length(var.ingress_rules) > 0 &&
      alltrue([
        for rule in var.ingress_rules :
        length(trimspace(rule.description)) > 0 &&
        length(rule.cidr_blocks) > 0
      ])
    )
    error_message = "ingress_rules no puede estar vacio y cada regla debe tener descripcion y al menos un CIDR de origen."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      alltrue([
        for cidr in rule.cidr_blocks :
        can(cidrnetmask(cidr)) && cidr != "0.0.0.0/0"
      ])
    ])
    error_message = "Los origenes de ingress deben ser CIDR IPv4 validos y no pueden incluir 0.0.0.0/0."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      !contains(["tcp", "6"], lower(rule.protocol)) || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "Para reglas TCP, from_port y to_port deben estar entre 1 y 65535, y to_port debe ser mayor o igual que from_port."
  }
}

variable "egress_rules" {
  description = "Reglas de salida explicitas del grupo de seguridad, con destinos CIDR y puertos declarados por regla."
  type = list(object({
    description = optional(string, "Regla de salida administrada por Terraform")
    from_port   = number
    to_port     = number
    protocol    = optional(string, "tcp")
    cidr_blocks = list(string)
  }))
  nullable = false

  default = [
    {
      description = "HTTPS saliente hacia servicios externos"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  validation {
    condition = (
      length(var.egress_rules) > 0 &&
      alltrue([
        for rule in var.egress_rules :
        length(trimspace(rule.description)) > 0 &&
        length(rule.cidr_blocks) > 0
      ])
    )
    error_message = "egress_rules no puede estar vacio y cada regla debe tener descripcion y al menos un CIDR de destino."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      alltrue([
        for cidr in rule.cidr_blocks :
        can(cidrnetmask(cidr))
      ])
    ])
    error_message = "Todos los destinos de egress_rules deben ser CIDR IPv4 validos."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      !contains(["tcp", "6"], lower(rule.protocol)) || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "Para reglas TCP, from_port y to_port deben estar entre 1 y 65535, y to_port debe ser mayor o igual que from_port."
  }
}

variable "ami_id" {
  description = "Identificador de la AMI aprobada para las instancias del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    error_message = "ami_id debe tener el formato ami- seguido de entre 8 y 17 caracteres hexadecimales en minuscula."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 permitido para la plantilla de lanzamiento."
  type        = string
  nullable    = false
  default     = "t3.micro"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "instance_type debe ser uno de los tipos aprobados: t3.micro, t3.small o t3.medium."
  }
}

variable "capacity" {
  description = "Limites y capacidad deseada del grupo de Auto Scaling."
  type = object({
    min_size         = number
    desired_capacity = number
    max_size         = number
  })
  nullable = false

  default = {
    min_size         = 2
    desired_capacity = 2
    max_size         = 4
  }

  validation {
    condition = (
      alltrue([
        for value in values(var.capacity) :
        value >= 0 && value == floor(value)
      ]) &&
      var.capacity.min_size <= var.capacity.desired_capacity &&
      var.capacity.desired_capacity <= var.capacity.max_size
    )
    error_message = "capacity debe usar enteros no negativos y cumplir min_size <= desired_capacity <= max_size."
  }
}

variable "target_cpu_utilization" {
  description = "Porcentaje promedio de CPU que la politica de Target Tracking intentara mantener."
  type        = number
  nullable    = false
  default     = 60

  validation {
    condition     = var.target_cpu_utilization > 0 && var.target_cpu_utilization <= 100
    error_message = "target_cpu_utilization debe ser mayor que 0 y menor o igual que 100."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes aplicadas a los recursos y propagadas a las instancias del grupo de Auto Scaling."
  type        = map(string)
  nullable    = false

  default = {
    ManagedBy = "Terraform"
    Service   = "notifications"
  }

  validation {
    condition = (
      length(var.common_tags) > 0 &&
      alltrue([
        for key, value in var.common_tags :
        length(trimspace(key)) > 0 && length(trimspace(value)) > 0
      ])
    )
    error_message = "common_tags debe contener al menos una etiqueta y todas sus claves y valores deben ser cadenas no vacias."
  }
}

// === ARCHIVO: README.md ===
# Servicio de notificaciones — operación con Terraform

Guía operativa única para preparar, validar y planificar la infraestructura del servicio de notificaciones. Todos los comandos se ejecutan desde la raíz del repositorio, donde se encuentran main.tf, variables.tf, outputs.tf, providers.tf y versions.tf.

## Requisitos

- Terraform 1.9 o superior dentro del rango declarado en versions.tf.
- AWS CLI v2 para iniciar sesión mediante IAM Identity Center y consultar STS.
- Acceso de red a los registros de providers de Terraform y a las APIs de AWS.
- Un perfil, rol o identidad de carga autorizada para la cuenta de destino.
- Permisos suficientes para consultar la identidad y ejecutar el plan sobre los recursos del reto.

La región configurada por el esqueleto es us-east-1. Las zonas de disponibilidad, los CIDR, la AMI, la capacidad y la cuenta esperada se administran en el archivo tfvars del ambiente correspondiente. No agregue access keys, secret keys, tokens ni contraseñas a los archivos .tf o .tfvars.

## Autenticación AWS sin credenciales estáticas

El provider utiliza la cadena de credenciales estándar de AWS. Puede autenticarse con IAM Identity Center, un rol asumido previamente por la organización, una identidad de carga o variables temporales suministradas por el entorno de ejecución.

Para una sesión local con IAM Identity Center, configure una sola vez un perfil:

    aws configure sso --profile notificaciones-dev

Antes de cada sesión, inicie sesión y seleccione el perfil en la terminal:

    aws sso login --profile notificaciones-dev
    export AWS_PROFILE=notificaciones-dev

En PowerShell, la selección del perfil se realiza así:

    aws sso login --profile notificaciones-dev
    $env:AWS_PROFILE = "notificaciones-dev"

También puede utilizar un perfil ya existente cambiando el valor de AWS_PROFILE. Si la ejecución ocurre en un entorno con rol de instancia o identidad de carga, no es necesario exportar un perfil: la cadena del provider tomará esa identidad.

Compruebe siempre la sesión antes de continuar:

    aws sts get-caller-identity

La respuesta debe mostrar el Account, Arn y UserId que se utilizarán realmente. Si aparece ExpiredToken, renueve la sesión con aws sso login. Si aparece NoCredentialProviders o un error equivalente, revise AWS_PROFILE o la identidad asignada al entorno.

No configure access_key ni secret_key dentro del bloque provider, no copie credenciales a terraform.tfvars y no comparta archivos de estado o planes que puedan contener información sensible.

## Estructura de módulos

La raíz orquesta módulos pequeños y mantiene separados sus contratos de entrada y salida:

    .
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    ├── providers.tf
    ├── versions.tf
    ├── README.md
    ├── environments
    │   ├── dev
    │   │   └── terraform.tfvars
    │   └── prod
    │       └── terraform.tfvars
    ├── modules
    │   ├── foundation
    │   │   ├── identity.tf
    │   │   ├── variables.tf
    │   │   └── outputs.tf
    │   ├── network
    │   │   ├── vpc.tf
    │   │   ├── variables.tf
    │   │   └── outputs.tf
    │   ├── subnets
    │   │   ├── subnets.tf
    │   │   ├── variables.tf
    │   │   └── outputs.tf
    │   ├── security_group
    │   │   ├── security_group.tf
    │   │   ├── variables.tf
    │   │   └── outputs.tf
    │   ├── launch_template
    │   │   ├── launch_template.tf
    │   │   ├── variables.tf
    │   │   └── outputs.tf
    │   ├── autoscaling_group
    │   │   ├── autoscaling_group.tf
    │   │   ├── variables.tf
    │   │   └── outputs.tf
    │   └── autoscaling_policy
    │       ├── autoscaling_policy.tf
    │       ├── variables.tf
    │       └── outputs.tf
    └── tests
        └── acceptance

Responsabilidad operativa de cada directorio:

- foundation: obtiene la identidad efectiva y aplica la comprobación de la cuenta esperada.
- network: contiene la red principal del servicio.
- subnets: contiene las subredes privadas y su distribución por zona.
- security_group: contiene el perímetro de red declarado para el servicio.
- launch_template: contiene la configuración de las instancias que se lanzarán.
- autoscaling_group: contiene la capacidad, las subredes de despliegue y las comprobaciones de estado.
- autoscaling_policy: contiene la política de escalado asociada al grupo.
- environments: contiene únicamente los valores no secretos de cada ambiente.
- tests/acceptance: contiene las verificaciones automatizadas de aceptación.

Los archivos variables.tf definen los contratos de entrada; outputs.tf expone los valores necesarios para conectar los módulos y consultar el resultado. Los valores concretos se cambian en environments/<ambiente>/terraform.tfvars, no dentro de los recursos.

## Formato, inicialización y validación

Ejecute primero el formateador recursivo:

    terraform fmt -recursive

Compruebe que no queden diferencias de formato:

    terraform fmt -check -recursive

Inicialice los providers sin configurar un backend:

    terraform init -backend=false

Este modo prepara el directorio de trabajo para validar y planificar sin configurar estado remoto. Si cambia la versión o el origen de un provider, vuelva a ejecutar la inicialización.

Valide la configuración:

    terraform validate

El orden operativo es fmt, init y validate. No continúe al plan mientras validate devuelva errores. Los mensajes de validation forman parte del contrato de entrada: corrija el valor señalado en el tfvars del ambiente en lugar de eliminar la condición.

## Verificación de la cuenta esperada

Cada environments/<ambiente>/terraform.tfvars declara expected_account_id. Antes de planificar, obtenga la cuenta activa:

    aws sts get-caller-identity --query Account --output text

Localice el valor esperado para el ambiente sin modificarlo:

    grep '^expected_account_id' environments/dev/terraform.tfvars

Para producción, repita la consulta sobre environments/prod/terraform.tfvars. El identificador devuelto por STS debe coincidir exactamente con el valor esperado del ambiente.

Si no coinciden, detenga el proceso. Seleccione el perfil o rol correcto y vuelva a consultar STS; no cambie expected_account_id para forzar el plan ni omita la validación. Durante el plan, foundation vuelve a leer la identidad efectiva mediante STS y la configuración debe detenerse cuando la cuenta no esté autorizada.

La cuenta esperada es un dato de control, no un secreto. Aun así, los archivos de sesión, caché del CLI y credenciales temporales deben permanecer fuera del repositorio.

## Estrategia multi-AZ

La topología de cada ambiente se declara en private_subnets dentro de su tfvars. Para operar con alta disponibilidad:

1. Declare al menos dos subredes privadas.
2. Asigne cada subred a una zona de disponibilidad diferente dentro de us-east-1.
3. Use un CIDR válido, contenido en la VPC y sin solapamiento con las demás subredes.
4. Mantenga claves estables para las entradas del mapa; no las renombre solo para provocar una reorganización.
5. Distribuya el grupo de Auto Scaling entre los identificadores de esas subredes.
6. Defina min_size, desired_capacity y max_size como enteros no negativos y respete min_size <= desired_capacity <= max_size.

Para consultar las zonas disponibles con la identidad activa:

    aws ec2 describe-availability-zones --region us-east-1 --filters Name=state,Values=available --query "AvailabilityZones[].ZoneName" --output table

No copie zonas de otro ambiente sin comprobar que existen y están disponibles en la cuenta. Una configuración con dos entradas que apuntan a la misma zona no cumple la distribución multi-AZ. Tampoco basta con declarar dos subredes si el grupo de cómputo no recibe ambas.

Al cambiar CIDR, zonas o cantidad de subredes, revise cuidadosamente el plan. Las modificaciones de red pueden producir reemplazos; no las aplique si el alcance no corresponde al cambio solicitado. La capacidad deseada puede distribuirse de forma desigual cuando no es múltiplo del número de zonas, por lo que debe revisarse junto con los límites mínimo y máximo.

## Planificación por ambiente

Para desarrollo:

    terraform plan -var-file=environments/dev/terraform.tfvars -out=dev.tfplan

Para producción:

    terraform plan -var-file=environments/prod/terraform.tfvars -out=prod.tfplan

Use un solo ambiente por comando y no mezcle valores de dev con prod. El parámetro -var-file es obligatorio porque la selección del ambiente no debe depender de valores locales implícitos.

Antes de aceptar un plan, verifique:

- Que la identidad y la cuenta coinciden con el ambiente seleccionado.
- Que la región y las zonas corresponden a us-east-1.
- Que los nombres llevan el prefijo del proyecto y del ambiente.
- Que la cantidad de subredes y zonas coincide con el tfvars.
- Que la capacidad resultante respeta los tres límites configurados.
- Que no aparecen creaciones, modificaciones o destrucciones ajenas al servicio.
- Que no se proponen direcciones IP públicas para las instancias del servicio.

Puede inspeccionar el plan guardado con:

    terraform show dev.tfplan

Los archivos .tfplan no deben versionarse ni compartirse sin revisión. Para una nueva planificación, vuelva a autenticarse si la sesión expiró y genere un plan nuevo; no reutilice un plan antiguo después de cambiar tfvars o credenciales.

## Problemas frecuentes

- Error de credenciales o token expirado: ejecute nuevamente aws sso login y compruebe STS.
- Cuenta distinta de expected_account_id: cambie al perfil o rol autorizado y repita la verificación.
- Error de inicialización del provider: ejecute terraform init -backend=false y compruebe conectividad.
- Error de validación de CIDR, AMI, puertos o capacidad: corrija el tfvars indicado por el mensaje.
- Zona no disponible: consulte describe-availability-zones y seleccione zonas válidas para la cuenta.
- Plan con recursos inesperados: confirme el archivo -var-file, el perfil activo y el estado local antes de continuar.

No versione .terraform, archivos .tfstate, respaldos de estado ni planes generados. Mantenga los secretos fuera del repositorio y conserve este README como única documentación operativa del entregable.

// === ARCHIVO: environments/dev/terraform.tfvars ===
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

// === ARCHIVO: environments/prod/terraform.tfvars ===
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

// === ARCHIVO: modules/foundation/variables.tf ===
variable "expected_account_id" {
  description = <<-EOT
    Identificador de la cuenta AWS en la que se autoriza el despliegue.
    Debe ser una cadena de exactamente 12 digitos, sin espacios, guiones ni
    prefijos. El modulo foundation compara este valor con la cuenta devuelta
    por STS y detiene el plan cuando no coinciden, evitando aprovisionar
    recursos en una cuenta equivocada.
  EOT

  type     = string
  nullable = false

  validation {
    condition = (
      var.expected_account_id == trimspace(var.expected_account_id) &&
      can(regex("^[0-9]{12}$", var.expected_account_id))
    )

    error_message = "expected_account_id debe contener exactamente 12 digitos numericos, por ejemplo 123456789012, sin espacios ni caracteres adicionales."
  }
}

// === ARCHIVO: modules/foundation/outputs.tf ===
output "account_id" {
  description = <<-EOT
    Cuenta AWS efectiva obtenida mediante STS. El valor solo queda disponible
    despues de que la lectura de identidad finaliza correctamente y supera la
    validacion contra expected_account_id del modulo foundation.
  EOT

  value = data.aws_caller_identity.current.account_id
}

output "arn" {
  description = <<-EOT
    ARN de la identidad IAM o del rol asumido que Terraform esta utilizando.
    Permite comprobar que el despliegue se ejecuta con la identidad esperada
    sin almacenar credenciales estaticas en el repositorio.
  EOT

  value = data.aws_caller_identity.current.arn
}

output "user_id" {
  description = <<-EOT
    Identificador unico que AWS asigna a la identidad efectiva. En un rol
    asumido incluye el identificador de sesion y sirve para contrastar el
    resultado de STS con la identidad autorizada para el entorno.
  EOT

  value = data.aws_caller_identity.current.user_id
}

// === ARCHIVO: modules/network/variables.tf ===
variable "vpc_cidr" {
  description = <<-EOT
    Bloque CIDR IPv4 que se asignara a la VPC del servicio de notificaciones.
    Debe ser un CIDR valido y su prefijo debe estar entre /16 y /24 para
    reservar espacio suficiente sin aceptar rangos excesivamente amplios.
  EOT

  type     = string
  nullable = false

  validation {
    condition = (
      can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", var.vpc_cidr)) &&
      can(cidrnetmask(var.vpc_cidr))
    )

    error_message = "vpc_cidr debe ser un CIDR IPv4 valido en notacion CIDR, por ejemplo 10.20.0.0/16; no se admiten direcciones IPv6 ni valores sin prefijo."
  }

  validation {
    condition = (
      try(tonumber(element(split("/", var.vpc_cidr), 1)), -1) >= 16 &&
      try(tonumber(element(split("/", var.vpc_cidr), 1)), -1) <= 24
    )

    error_message = "El prefijo de vpc_cidr debe estar entre /16 y /24, ambos incluidos; use un rango acorde con la capacidad requerida por el servicio."
  }
}

variable "name_prefix" {
  description = <<-EOT
    Prefijo comun para nombrar los recursos de red del servicio. Debe ser
    estable entre ejecuciones y suficientemente especifico para distinguir el
    proyecto y el ambiente sin incrustar credenciales ni datos sensibles.
  EOT

  type     = string
  nullable = false

  validation {
    condition = (
      length(trimspace(var.name_prefix)) >= 3 &&
      length(trimspace(var.name_prefix)) <= 64
    )

    error_message = "name_prefix debe contener entre 3 y 64 caracteres utiles, sin contar espacios iniciales o finales."
  }
}

variable "common_tags" {
  description = <<-EOT
    Mapa de etiquetas corporativas que se combinara con las etiquetas propias
    de cada recurso de red. Permite conservar de forma consistente la
    trazabilidad de servicio, ambiente y propiedad en todos los ambientes.
  EOT

  type     = map(string)
  default  = {}
  nullable = false

  validation {
    condition = alltrue([
      for tag_key, tag_value in var.common_tags :
      length(trimspace(tag_key)) > 0 && length(trimspace(tag_value)) > 0
    ])

    error_message = "common_tags no puede contener claves ni valores vacios o compuestos unicamente por espacios."
  }
}

// === ARCHIVO: modules/network/outputs.tf ===
# Salidas del modulo de red. Unicamente exponen atributos del recurso
# aws_vpc.notifications definido en vpc.tf; los modulos de subredes, seguridad
# y computo consumen estos valores en lugar de reconstruir identificadores o
# repetir el bloque CIDR de la VPC del servicio de notificaciones.

output "vpc_id" {
  description = "Identificador de la VPC de notificaciones, usado para asociar subredes privadas y grupos de seguridad dentro de la misma red."
  value       = aws_vpc.notifications.id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR IPv4 de la VPC, usado para derivar las subredes privadas y acotar las reglas de red de minimo privilegio."
  value       = aws_vpc.notifications.cidr_block
}

// === ARCHIVO: modules/subnets/variables.tf ===
# Entradas del modulo de subredes. La topologia se recibe como un mapa para que
# cada entrada produzca exactamente una subred privada en subnets.tf; las
# validaciones fallan durante el plan antes de que el proveedor AWS reciba una
# configuracion ambigua, vacia o concentrada en una sola zona.

variable "vpc_id" {
  description = "Identificador de la VPC donde se crearan las subredes privadas del servicio de notificaciones."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0
    error_message = "vpc_id no puede estar vacio; debe referenciar la VPC entregada por el modulo network."
  }
}

variable "private_subnets" {
  description = "Mapa de subredes privadas. Cada clave identifica una subred y su valor define cidr_block y availability_zone dentro de la VPC."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  nullable = false

  validation {
    condition     = length(var.private_subnets) > 0
    error_message = "private_subnets debe declarar al menos una subred privada para el servicio de notificaciones."
  }

  validation {
    condition = alltrue([
      for subnet_key, subnet in var.private_subnets :
      length(trimspace(subnet_key)) > 0 &&
      length(trimspace(subnet.cidr_block)) > 0 &&
      length(trimspace(subnet.availability_zone)) > 0
    ])
    error_message = "Cada entrada de private_subnets debe tener una clave, un cidr_block y una availability_zone no vacios."
  }

  validation {
    condition = length(distinct([
      for subnet in values(var.private_subnets) : subnet.availability_zone
    ])) == length(var.private_subnets)
    error_message = "Las subredes privadas deben usar zonas de disponibilidad distintas; no se permiten availability_zone duplicadas."
  }

  validation {
    condition = alltrue([
      for subnet in values(var.private_subnets) :
      can(cidrhost(subnet.cidr_block, 0))
    ])
    error_message = "Cada cidr_block de private_subnets debe ser un bloque CIDR IPv4 valido, por ejemplo 10.20.1.0/24."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de servicio, ambiente y propiedad que se combinan con las etiquetas especificas de cada subred."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for tag_key in keys(var.common_tags) : length(trimspace(tag_key)) > 0
    ])
    error_message = "Las claves de common_tags no pueden estar vacias para conservar una convencion de etiquetado consistente."
  }
}

// === ARCHIVO: modules/subnets/outputs.tf ===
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

// === ARCHIVO: modules/security_group/variables.tf ===
# Contrato de entrada del grupo de seguridad del servicio de notificaciones.
# Las reglas se reciben de forma explicita para que la red no dependa de las
# reglas permisivas que AWS crea cuando un grupo de seguridad no las declara.
variable "vpc_id" {
  description = "Identificador de la VPC donde se creara el grupo de seguridad del servicio."
  type        = string
  nullable    = false

  validation {
    condition     = trimspace(var.vpc_id) != ""
    error_message = "vpc_id no puede estar vacio; debe identificar la VPC del servicio de notificaciones."
  }
}

variable "ingress_rules" {
  description = "Reglas de entrada IPv4 explicitas. Cada regla debe declarar descripcion, puertos, protocolo y al menos un CIDR de origen."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  nullable = false
  default  = []

  validation {
    condition     = length(var.ingress_rules) > 0
    error_message = "ingress_rules debe contener al menos una regla explicita; una lista vacia dejaria el acceso de entrada sin definir."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      trimspace(rule.description) != "" && trimspace(rule.protocol) != ""
    ])
    error_message = "Cada regla de entrada debe incluir una descripcion y un protocolo no vacios."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules : (
        length(rule.cidr_blocks) > 0 &&
        alltrue([
          for cidr in rule.cidr_blocks : can(cidrnetmask(cidr))
        ]) &&
        !contains(rule.cidr_blocks, "0.0.0.0/0")
      )
    ])
    error_message = "Las reglas de entrada requieren CIDR IPv4 validos y no permiten 0.0.0.0/0 como origen."
  }

  validation {
    condition = alltrue([
      for rule in var.ingress_rules :
      lower(trimspace(rule.protocol)) != "tcp" || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "En reglas TCP de entrada, from_port y to_port deben estar entre 1 y 65535, con from_port menor o igual que to_port."
  }
}

variable "egress_rules" {
  description = "Reglas de salida IPv4 explicitas. Se declaran aparte de las de entrada para evitar depender de una regla de salida implicita."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  nullable = false
  default  = []

  validation {
    condition     = length(var.egress_rules) > 0
    error_message = "egress_rules debe contener al menos una regla explicita de salida."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      trimspace(rule.description) != "" && trimspace(rule.protocol) != ""
    ])
    error_message = "Cada regla de salida debe incluir una descripcion y un protocolo no vacios."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules : (
        length(rule.cidr_blocks) > 0 &&
        alltrue([
          for cidr in rule.cidr_blocks : can(cidrnetmask(cidr))
        ])
      )
    ])
    error_message = "Las reglas de salida requieren al menos un destino y todos los CIDR deben ser IPv4 validos."
  }

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      lower(trimspace(rule.protocol)) != "tcp" || (
        rule.from_port >= 1 &&
        rule.from_port <= 65535 &&
        rule.to_port >= rule.from_port &&
        rule.to_port <= 65535
      )
    ])
    error_message = "En reglas TCP de salida, from_port y to_port deben estar entre 1 y 65535, con from_port menor o igual que to_port."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de servicio, ambiente y propiedad que se combinan con la etiqueta Name del grupo de seguridad."
  type        = map(string)
  nullable    = false
  default     = {}
}

// === ARCHIVO: modules/security_group/outputs.tf ===
# El identificador es la unica referencia necesaria para asociar el grupo de
# seguridad a la plantilla de lanzamiento. Las reglas permanecen encapsuladas
# dentro del modulo y no se exponen como parte de su contrato publico.
output "security_group_id" {
  description = "ID del grupo de seguridad de notificaciones. Debe entregarse en security_group_ids del modulo launch_template para que las instancias se creen con esta politica de red."
  value       = aws_security_group.notifications.id
  sensitive   = false
}

output "security_group_arn" {
  description = "ARN del grupo de seguridad para trazabilidad y auditoria. No sustituye al identificador que consume la plantilla de lanzamiento."
  value       = aws_security_group.notifications.arn
  sensitive   = false
}

// === ARCHIVO: modules/launch_template/variables.tf ===
# Contrato de entrada para una plantilla de lanzamiento sin direcciones IP
# publicas. La asociacion de red e IMDSv2 se resuelven en el recurso dueno de
# esta capacidad; aqui solo se validan los parametros que recibe el modulo.
variable "ami_id" {
  description = "Identificador de la imagen de maquina de Amazon que usaran las instancias del servicio de notificaciones."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^ami-", var.ami_id))
    error_message = "ami_id debe ser un identificador de AMI valido y comenzar con el prefijo ami-."
  }
}

variable "instance_type" {
  description = "Tipo de instancia aprobado para el servicio. Se limita a la familia t3 en los tamanos micro, small y medium."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "instance_type debe ser uno de los valores aprobados: t3.micro, t3.small o t3.medium."
  }
}

variable "security_group_ids" {
  description = "Lista de grupos de seguridad que se asociaran a la interfaz de red de cada instancia creada desde la plantilla."
  type        = list(string)
  nullable    = false
  default     = []

  validation {
    condition     = length(var.security_group_ids) > 0
    error_message = "security_group_ids debe contener al menos un grupo de seguridad; no se permite lanzar instancias sin una politica de red explicita."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de proyecto, ambiente y propiedad que se aplican a la plantilla y se propagan a las instancias."
  type        = map(string)
  nullable    = false
  default     = {}
}

// === ARCHIVO: modules/launch_template/outputs.tf ===
output "launch_template_id" {
  description = "Identificador de la plantilla de lanzamiento que se inyecta en el grupo de Auto Scaling."
  value       = aws_launch_template.notifications.id
}

output "latest_version" {
  description = "Version mas reciente de la plantilla; el grupo de Auto Scaling la usa para fijar el despliegue."
  value       = aws_launch_template.notifications.latest_version
}

output "launch_template_name" {
  description = "Nombre asignado a la plantilla para facilitar su identificacion en la consola y en auditorias."
  value       = aws_launch_template.notifications.name
}

output "launch_template_arn" {
  description = "ARN de la plantilla de lanzamiento para trazabilidad e integraciones que requieran el recurso completo."
  value       = aws_launch_template.notifications.arn
}

// === ARCHIVO: modules/autoscaling_group/variables.tf ===
variable "capacity" {
  description = "Capacidad minima, deseada y maxima del grupo de Auto Scaling del servicio de notificaciones."
  type = object({
    min_size         = number
    desired_capacity = number
    max_size         = number
  })
  nullable = false

  validation {
    condition = (
      var.capacity.min_size >= 0 &&
      var.capacity.desired_capacity >= 0 &&
      var.capacity.max_size >= 0 &&
      floor(var.capacity.min_size) == var.capacity.min_size &&
      floor(var.capacity.desired_capacity) == var.capacity.desired_capacity &&
      floor(var.capacity.max_size) == var.capacity.max_size
    )
    error_message = "Los limites de capacidad deben ser numeros enteros no negativos."
  }

  validation {
    condition = (
      var.capacity.min_size <= var.capacity.desired_capacity &&
      var.capacity.desired_capacity <= var.capacity.max_size
    )
    error_message = "La capacidad debe cumplir min_size <= desired_capacity <= max_size."
  }
}

variable "private_subnet_ids" {
  description = "Subredes privadas en zonas de disponibilidad distintas donde se distribuiran las instancias."
  type        = list(string)
  nullable    = false

  validation {
    condition = (
      length(var.private_subnet_ids) >= 2 &&
      length(distinct(var.private_subnet_ids)) == length(var.private_subnet_ids)
    )
    error_message = "private_subnet_ids debe contener al menos dos identificadores de subred distintos, sin duplicados."
  }

  validation {
    condition = alltrue([
      for subnet_id in var.private_subnet_ids : length(trimspace(subnet_id)) > 0
    ])
    error_message = "Todos los identificadores de subred deben ser cadenas no vacias."
  }
}

variable "launch_template_id" {
  description = "Identificador de la plantilla de lanzamiento que define la configuracion de las instancias."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.launch_template_id)) > 0
    error_message = "launch_template_id no puede estar vacio."
  }
}

variable "launch_template_version" {
  description = "Version de la plantilla de lanzamiento que utilizara el grupo de Auto Scaling."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.launch_template_version)) > 0
    error_message = "launch_template_version no puede estar vacio."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes de proyecto, ambiente y propiedad que se propagan al grupo y a sus instancias."
  type        = map(string)
  default     = {}
  nullable    = false
}

// === ARCHIVO: modules/autoscaling_group/outputs.tf ===
output "autoscaling_group_name" {
  description = "Nombre del grupo de Auto Scaling requerido por la politica de escalado y por las consultas operativas."
  value       = aws_autoscaling_group.notifications.name
}

output "arn" {
  description = "ARN del grupo de Auto Scaling para integraciones, permisos y trazabilidad del servicio."
  value       = aws_autoscaling_group.notifications.arn
}

output "autoscaling_group_id" {
  description = "Identificador del grupo de Auto Scaling, util para referencias externas que no requieran su ARN."
  value       = aws_autoscaling_group.notifications.id
}

output "autoscaling_group_availability_zones" {
  description = "Zonas de disponibilidad efectivamente asociadas al grupo para comprobar su distribucion multi-AZ."
  value       = aws_autoscaling_group.notifications.availability_zones
}

// === ARCHIVO: modules/autoscaling_policy/variables.tf ===
variable "autoscaling_group_name" {
  description = "Nombre del Auto Scaling Group del servicio de notificaciones sobre el que se aplica la politica de escalado por seguimiento de objetivo."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.autoscaling_group_name)) > 0
    error_message = "autoscaling_group_name no puede estar vacio ni contener unicamente espacios; debe identificar el grupo de computo del servicio de notificaciones."
  }
}

variable "target_cpu_utilization" {
  description = "Porcentaje objetivo promedio de utilizacion de CPU que la politica TargetTrackingScaling debe mantener en el Auto Scaling Group."
  type        = number
  nullable    = false
  default     = 50

  validation {
    condition     = var.target_cpu_utilization >= 10 && var.target_cpu_utilization <= 90
    error_message = "target_cpu_utilization debe ser un numero entre 10 y 90 para mantener un margen operativo seguro: valores menores provocan sobreaprovisionamiento y valores mayores degradan la capacidad de respuesta."
  }
}

// === ARCHIVO: main.tf ===
locals {
  name_prefix = "${var.project}-${var.environment}-notifications"

  common_tags = merge(
    var.common_tags,
    {
      Project     = var.project
      Environment = var.environment
      Service     = "notifications"
      ManagedBy   = "terraform"
    }
  )
}

module "foundation" {
  source = "./modules/foundation"

  expected_account_id = var.expected_account_id
}

module "network" {
  source = "./modules/network"

  vpc_cidr    = var.vpc_cidr
  name_prefix = local.name_prefix
  common_tags = local.common_tags
}

module "subnets" {
  source = "./modules/subnets"

  vpc_id          = module.network.vpc_id
  private_subnets = var.private_subnets
  common_tags     = local.common_tags
}

module "security_group" {
  source = "./modules/security_group"

  vpc_id        = module.network.vpc_id
  ingress_rules = var.ingress_rules
  egress_rules  = var.egress_rules
  common_tags   = local.common_tags
}

module "launch_template" {
  source = "./modules/launch_template"

  ami_id             = var.ami_id
  instance_type      = var.instance_type
  security_group_ids = [module.security_group.security_group_id]
  common_tags        = local.common_tags
}

module "autoscaling_group" {
  source = "./modules/autoscaling_group"

  capacity                = var.capacity
  private_subnet_ids      = module.subnets.private_subnet_ids
  launch_template_id      = module.launch_template.launch_template_id
  launch_template_version = module.launch_template.latest_version
  common_tags             = local.common_tags
}

module "autoscaling_policy" {
  source = "./modules/autoscaling_policy"

  autoscaling_group_name = module.autoscaling_group.autoscaling_group_name
  target_cpu_utilization = var.target_cpu_utilization
}

// === ARCHIVO: outputs.tf ===
output "vpc_id" {
  description = "Identificador de la VPC que aloja el servicio de notificaciones."
  value       = module.network.vpc_id
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas distribuidas entre zonas de disponibilidad."
  value       = module.subnets.private_subnet_ids
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad aplicado al computo del servicio."
  value       = module.security_group.security_group_id
}

output "launch_template_id" {
  description = "Identificador de la plantilla de lanzamiento utilizada por el grupo de Auto Scaling."
  value       = module.launch_template.launch_template_id
}

output "autoscaling_group_name" {
  description = "Nombre del grupo de Auto Scaling del servicio de notificaciones."
  value       = module.autoscaling_group.autoscaling_group_name
}

output "policy_arn" {
  description = "ARN de la politica de escalado por seguimiento de utilizacion de CPU."
  value       = module.autoscaling_policy.policy_arn
}

output "account_id" {
  description = "Cuenta de AWS validada mediante la identidad efectiva de STS."
  value       = module.foundation.account_id
}
```
