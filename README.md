# Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones

El objetivo de este reto es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform en AWS. El servicio de notificaciones es crítico para la comunicación interna y externa de la empresa, requiriendo alta disponibilidad y escalabilidad. Debes asegurar que la infraestructura sea versionada y que pueda ser desplegada de manera automatizada y reproducible.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL (Terraform)
- **Framework:** Terraform con modulos reutilizables sobre AWS Provider (hashicorp/aws)
- **Version:** Terraform >= 1.9 (HCL2), AWS Provider ~> 5.0

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `terraform init -backend=false && terraform -chdir=modules/autoscaling_group init -backend=false && terraform -chdir=modules/autoscaling_policy init -backend=false && terraform -chdir=modules/foundation init -backend=false && terraform -chdir=modules/launch_template init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/security_group init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/autoscaling_group validate && terraform -chdir=modules/autoscaling_policy validate && terraform -chdir=modules/foundation validate && terraform -chdir=modules/launch_template validate && terraform -chdir=modules/network validate && terraform -chdir=modules/security_group validate && terraform -chdir=modules/subnets validate` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `terraform init -backend=false && terraform -chdir=modules/autoscaling_group init -backend=false && terraform -chdir=modules/autoscaling_policy init -backend=false && terraform -chdir=modules/foundation init -backend=false && terraform -chdir=modules/launch_template init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/security_group init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/autoscaling_group validate && terraform -chdir=modules/autoscaling_policy validate && terraform -chdir=modules/foundation validate && terraform -chdir=modules/launch_template validate && terraform -chdir=modules/network validate && terraform -chdir=modules/security_group validate && terraform -chdir=modules/subnets validate`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración inicial de Terraform

**Objetivo:** Configurar el entorno de Terraform para trabajar con AWS.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Fija required_version y el proveedor hashicorp/aws en required_providers; parametriza la región y la cuenta esperada, y utiliza la cadena de credenciales del entorno.
- Mantén la configuración del provider y las variables comunes como soporte, no como piezas, e implementa p1 en modules/foundation/caller_identity.tf.
- Ejecuta fmt, validate y los casos de aceptación de p1 con AWS/STS simulado; una credencial inválida, una cuenta distinta o un fallo de STS debe impedir que el plan continúe.

**Entregable:** Configuración raíz de Terraform para AWS, versionada y sin credenciales embebidas, acompañada de un módulo foundation que valida la identidad y la cuenta AWS mediante una fuente de datos.

<details>
<summary>Pistas de conocimiento</summary>

- Recuerda que las credenciales de AWS deben ser manejadas de forma segura.
- El archivo de configuración debe ser versionado junto con el código.

</details>

### Fase 2: Definición de la red

**Objetivo:** Definir la red para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Crea una VPC para el servicio de notificaciones.
- Define subredes públicas y privadas dentro de la VPC.
- Configura grupos de seguridad para permitir el tráfico necesario.

**Entregable:** Archivo de Terraform que define la red para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad.

<details>
<summary>Pistas de conocimiento</summary>

- Recuerda que la VPC debe ser aislada y segura.
- Las subredes deben ser diseñadas para soportar alta disponibilidad.

</details>

### Fase 3: Aprovisionamiento del computo

**Objetivo:** Aprovisionar los recursos de computo necesarios para el servicio de notificaciones.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Implementa p5, p6 y p7 en sus propios archivos y módulos; la composición raíz solo inyecta security_group_ids, private_subnet_ids, launch_template_id y autoscaling_group_name.
- El grupo de autoescalado debe usar al menos dos subredes privadas, validar min_size <= desired_capacity <= max_size y referenciar la plantilla que exige IMDSv2.
- La política debe usar target tracking sobre CPU; ejecuta sus casos con AWS simulado y comprueba que las validaciones y los errores del proveedor no dejen una política registrada como creada.

**Entregable:** Módulo de cómputo compuesto por plantilla de lanzamiento, grupo de autoescalado y política de escalado por CPU, cableado por la composición raíz con las salidas de red y verificado sin aprovisionamiento real.

<details>
<summary>Pistas de conocimiento</summary>

- Recuerda que los recursos de computo deben ser altamente disponibles.
- Las políticas de autoescalado deben ser configuradas para manejar picos de carga.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y para qué se utiliza en este contexto?
- **paraQueSirve**: ¿Para qué sirve versionar la infraestructura del servicio de notificaciones?
- **comoSeUsa**: ¿Cómo se usa Terraform para definir la red y el computo del servicio de notificaciones?
- **erroresComunes**: ¿Cuáles son los errores comunes al configurar Terraform para AWS?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de la infraestructura con Terraform para el servicio de notificaciones?

## Criterios de Evaluacion

- Configuración inicial de Terraform con AWS.
- Definición de la red incluyendo VPC, subredes y grupos de seguridad.
- Aprovisionamiento de los recursos de computo con alta disponibilidad y políticas de autoescalado.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial de Terraform | Integración con AWS STS y validación de la identidad y cuenta de despliegue | `modules/foundation/identity.tf:data.aws_caller_identity.current` | La configuración es válida y un plan con identidad simulada expone account_id, arn y user_id cuando la cuenta coincide con la esperada.; La ausencia de credenciales, una cuenta AWS distinta o la indisponibilidad de STS produce un error explícito y ningún cambio de red o cómputo.; La configuración no contiene claves de acceso ni secretos escritos literalmente. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Definición de la red | Diseño de una VPC con validación de CIDR y configuración DNS segura | `modules/network/vpc.tf:aws_vpc.notifications` | Un plan con AWS simulado propone una VPC con DNS habilitado, las subredes privadas configuradas en zonas de disponibilidad distintas y un grupo de seguridad asociado a esa VPC.; Ninguna subred asigna IP pública automáticamente y el grupo de seguridad no admite ingress abierto a 0.0.0.0/0.; Un CIDR inválido, zonas de disponibilidad duplicadas, un ingress abierto o un puerto fuera de rango se rechazan antes de aplicar cambios. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la red | Construcción declarativa de subredes privadas distribuidas entre zonas de disponibilidad | `modules/subnets/subnets.tf:aws_subnet.notifications` | Un plan con AWS simulado propone una VPC con DNS habilitado, las subredes privadas configuradas en zonas de disponibilidad distintas y un grupo de seguridad asociado a esa VPC.; Ninguna subred asigna IP pública automáticamente y el grupo de seguridad no admite ingress abierto a 0.0.0.0/0.; Un CIDR inválido, zonas de disponibilidad duplicadas, un ingress abierto o un puerto fuera de rango se rechazan antes de aplicar cambios. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la red | Definición y validación de reglas de red de mínimo privilegio | `modules/security_group/security_group.tf:aws_security_group.notifications` | Un plan con AWS simulado propone una VPC con DNS habilitado, las subredes privadas configuradas en zonas de disponibilidad distintas y un grupo de seguridad asociado a esa VPC.; Ninguna subred asigna IP pública automáticamente y el grupo de seguridad no admite ingress abierto a 0.0.0.0/0.; Un CIDR inválido, zonas de disponibilidad duplicadas, un ingress abierto o un puerto fuera de rango se rechazan antes de aplicar cambios. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Definición de plantillas de lanzamiento seguras y parametrizables | `modules/launch_template/launch_template.tf:aws_launch_template.notifications` | El plan propone una plantilla con IMDSv2 obligatorio, un grupo de autoescalado distribuido en al menos dos subredes y una política TargetTrackingScaling asociada al grupo.; La capacidad cumple min_size <= desired_capacity <= max_size y la política utiliza la métrica ASGAverageCPUUtilization con el objetivo configurado.; Una AMI mal formada, un tipo de instancia no permitido, una capacidad inconsistente, menos de dos subredes o un objetivo de CPU fuera de rango impiden el apply.; Un ValidationError simulado al crear la política se presenta con contexto y no deja la política registrada en el estado. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Modelado de capacidad elástica y despliegue multi-AZ con invariantes verificables | `modules/autoscaling_group/autoscaling_group.tf:aws_autoscaling_group.notifications` | El plan propone una plantilla con IMDSv2 obligatorio, un grupo de autoescalado distribuido en al menos dos subredes y una política TargetTrackingScaling asociada al grupo.; La capacidad cumple min_size <= desired_capacity <= max_size y la política utiliza la métrica ASGAverageCPUUtilization con el objetivo configurado.; Una AMI mal formada, un tipo de instancia no permitido, una capacidad inconsistente, menos de dos subredes o un objetivo de CPU fuera de rango impiden el apply.; Un ValidationError simulado al crear la política se presenta con contexto y no deja la política registrada en el estado. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Escalado por seguimiento de objetivo y propagación controlada de errores del proveedor | — | El plan propone una plantilla con IMDSv2 obligatorio, un grupo de autoescalado distribuido en al menos dos subredes y una política TargetTrackingScaling asociada al grupo.; La capacidad cumple min_size <= desired_capacity <= max_size y la política utiliza la métrica ASGAverageCPUUtilization con el objetivo configurado.; Una AMI mal formada, un tipo de instancia no permitido, una capacidad inconsistente, menos de dos subredes o un objetivo de CPU fuera de rango impiden el apply.; Un ValidationError simulado al crear la política se presenta con contexto y no deja la política registrada en el estado. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/autoscaling_group init -backend=false && terraform -chdir=modules/autoscaling_policy init -backend=false && terraform -chdir=modules/foundation init -backend=false && terraform -chdir=modules/launch_template init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/security_group init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/autoscaling_group validate && terraform -chdir=modules/autoscaling_policy validate && terraform -chdir=modules/foundation validate && terraform -chdir=modules/launch_template validate && terraform -chdir=modules/network validate && terraform -chdir=modules/security_group validate && terraform -chdir=modules/subnets validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
