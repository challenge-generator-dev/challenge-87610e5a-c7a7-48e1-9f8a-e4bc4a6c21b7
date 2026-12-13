# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevOps |
| Especialidad | DevSecOps |
| Stack | HCL (Terraform) / Terraform con modulos reutilizables sobre AWS Provider (hashicorp/aws) |
| Patron arquitectonico | IaC modular por responsabilidad (foundation, red, subredes, seguridad, computo y escalado) con modulo raiz orquestador, validaciones de entrada que fallan en plan y entornos por tfvars |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o.github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/autoscaling_group init -backend=false && terraform -chdir=modules/autoscaling_policy init -backend=false && terraform -chdir=modules/foundation init -backend=false && terraform -chdir=modules/launch_template init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/security_group init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/autoscaling_group validate && terraform -chdir=modules/autoscaling_policy validate && terraform -chdir=modules/foundation validate && terraform -chdir=modules/launch_template validate && terraform -chdir=modules/network validate && terraform -chdir=modules/security_group validate && terraform -chdir=modules/subnets validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/autoscaling_group init -backend=false && terraform -chdir=modules/autoscaling_policy init -backend=false && terraform -chdir=modules/foundation init -backend=false && terraform -chdir=modules/launch_template init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/security_group init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/autoscaling_group validate && terraform -chdir=modules/autoscaling_policy validate && terraform -chdir=modules/foundation validate && terraform -chdir=modules/launch_template validate && terraform -chdir=modules/network validate && terraform -chdir=modules/security_group validate && terraform -chdir=modules/subnets validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración inicial de Terraform**: Configuración raíz de Terraform para AWS, versionada y sin credenciales embebidas, acompañada de un módulo foundation que valida la identidad y la cuenta AWS mediante una fuente de datos.
- **Fase 2 — Definición de la red**: Archivo de Terraform que define la red para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad.
- **Fase 3 — Aprovisionamiento del computo**: Módulo de cómputo compuesto por plantilla de lanzamiento, grupo de autoescalado y política de escalado por CPU, cableado por la composición raíz con las salidas de red y verificado sin aprovisionamiento real.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/foundation/identity.tf` — La pieza p1 (Integración con AWS STS y validación de la identidad y cuenta de despliegue, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/vpc.tf` — La pieza p2 (Diseño de una VPC con validación de CIDR y configuración DNS segura, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/subnets/subnets.tf` — La pieza p3 (Construcción declarativa de subredes privadas distribuidas entre zonas de disponibilidad, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/security_group/security_group.tf` — La pieza p4 (Definición y validación de reglas de red de mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/launch_template/launch_template.tf` — La pieza p5 (Definición de plantillas de lanzamiento seguras y parametrizables, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/autoscaling_group/autoscaling_group.tf` — La pieza p6 (Modelado de capacidad elástica y despliegue multi-AZ con invariantes verificables, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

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

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para:.hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (32)

- `versions.tf`
- `providers.tf`
- `modules/foundation/identity.tf`
- `modules/network/vpc.tf`
- `modules/subnets/subnets.tf`
- `modules/security_group/security_group.tf`
- `modules/launch_template/launch_template.tf`
- `modules/autoscaling_group/autoscaling_group.tf`
- `tests/acceptance/f1.tftest.hcl`
- `tests/acceptance/f2.tftest.hcl`
- `tests/acceptance/f3.tftest.hcl`
- `modules/autoscaling_policy/autoscaling_policy.tf`
- `modules/autoscaling_policy/outputs.tf`
- `variables.tf`
- `README.md`
- `environments/dev/terraform.tfvars`
- `environments/prod/terraform.tfvars`
- `modules/foundation/variables.tf`
- `modules/foundation/outputs.tf`
- `modules/network/variables.tf`
- `modules/network/outputs.tf`
- `modules/subnets/variables.tf`
- `modules/subnets/outputs.tf`
- `modules/security_group/variables.tf`
- `modules/security_group/outputs.tf`
- `modules/launch_template/variables.tf`
- `modules/launch_template/outputs.tf`
- `modules/autoscaling_group/variables.tf`
- `modules/autoscaling_group/outputs.tf`
- `modules/autoscaling_policy/variables.tf`
- `main.tf`
- `outputs.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `modules` (presente)
- `modules/foundation` (presente)
- `modules/network` (presente)
- `modules/subnets` (presente)
- `modules/security_group` (presente)
- `modules/launch_template` (presente)
- `modules/autoscaling_group` (presente)
- `modules/autoscaling_policy` (presente)
- `environments` (presente)
- `environments/dev` (presente)
- `environments/prod` (presente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/autoscaling_group init -backend=false && terraform -chdir=modules/autoscaling_policy init -backend=false && terraform -chdir=modules/foundation init -backend=false && terraform -chdir=modules/launch_template init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/security_group init -backend=false && terraform -chdir=modules/subnets init -backend=false && terraform validate && terraform -chdir=modules/autoscaling_group validate && terraform -chdir=modules/autoscaling_policy validate && terraform -chdir=modules/foundation validate && terraform -chdir=modules/launch_template validate && terraform -chdir=modules/network validate && terraform -chdir=modules/security_group validate && terraform -chdir=modules/subnets validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **IaC modular por responsabilidad (foundation, red, subredes, seguridad, computo y escalado) con modulo raiz orquestador, validaciones de entrada que fallan en plan y entornos por tfvars**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform (corrida e2e matriz-5)
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*