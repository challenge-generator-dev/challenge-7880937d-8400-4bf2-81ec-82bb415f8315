# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de infraestructura con Terraform**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL (HashiCorp Configuration Language) / Terraform con módulos componibles y AWS Provider |
| Patron arquitectonico | Módulos atómicos por responsabilidad, composición raíz para el entorno de pruebas y validación posterior de solo lectura. Identidad, VPC, red del servicio, cómputo y validación se aíslan en módulos; el arranque no declara recursos administrados de red o cómputo. |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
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

1. Corre `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform -chdir=modules/network/service init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/validation validate && terraform -chdir=modules/network/service validate && terraform -chdir=modules/network/vpc validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform -chdir=modules/network/service init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/validation validate && terraform -chdir=modules/network/service validate && terraform -chdir=modules/network/vpc validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 2 — Definición de la infraestructura**: Archivo de configuración de Terraform con la red y el computo definidos.
- **Fase 3 — Despliegue y validación**: Configuración versionada y evidencia de una corrida e2e que aprovisiona la infraestructura y utiliza data.aws_instance.notification_service_validation para comprobar el estado y la red de la instancia.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/network/vpc/vpc.tf` — La pieza p2 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/service/subnet.tf` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/service/security_group.tf` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/compute/instance.tf` — La pieza p5 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/validation/instance_validation.tf` — La pieza p6 (fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f2 — Definición de la infraestructura | definición de red y validación de direccionamiento | `modules/network/service/subnet.tf:aws_vpc.notifications` | El plan define una VPC, una subred, un grupo de seguridad y una instancia enlazados mediante entradas y salidas, sin identificadores de cuenta, AMI, VPC o subred escritos directamente en los recursos.; El grupo de seguridad solo admite el puerto y el CIDR autorizados y no expone ingreso irrestricto desde 0.0.0.0/0.; Un CIDR inválido, una subred fuera de la VPC, un puerto fuera de rango o una AMI inexistente impiden completar el aprovisionamiento. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la infraestructura | segmentación de red y asociación de recursos | `modules/network/service/subnet.tf:aws_subnet.notifications` | El plan define una VPC, una subred, un grupo de seguridad y una instancia enlazados mediante entradas y salidas, sin identificadores de cuenta, AMI, VPC o subred escritos directamente en los recursos.; El grupo de seguridad solo admite el puerto y el CIDR autorizados y no expone ingreso irrestricto desde 0.0.0.0/0.; Un CIDR inválido, una subred fuera de la VPC, un puerto fuera de rango o una AMI inexistente impiden completar el aprovisionamiento. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la infraestructura | control de acceso de red con mínimo privilegio | `modules/network/service/security_group.tf:aws_security_group.notifications` | El plan define una VPC, una subred, un grupo de seguridad y una instancia enlazados mediante entradas y salidas, sin identificadores de cuenta, AMI, VPC o subred escritos directamente en los recursos.; El grupo de seguridad solo admite el puerto y el CIDR autorizados y no expone ingreso irrestricto desde 0.0.0.0/0.; Un CIDR inválido, una subred fuera de la VPC, un puerto fuera de rango o una AMI inexistente impiden completar el aprovisionamiento. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la infraestructura | aprovisionamiento de cómputo y composición de red | `modules/network/service/subnet.tf:aws_instance.notification_service` | El plan define una VPC, una subred, un grupo de seguridad y una instancia enlazados mediante entradas y salidas, sin identificadores de cuenta, AMI, VPC o subred escritos directamente en los recursos.; El grupo de seguridad solo admite el puerto y el CIDR autorizados y no expone ingreso irrestricto desde 0.0.0.0/0.; Un CIDR inválido, una subred fuera de la VPC, un puerto fuera de rango o una AMI inexistente impiden completar el aprovisionamiento. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Despliegue y validación | validación posterior al despliegue y detección de deriva observable | `modules/network/service/subnet.tf:data.aws_instance.notification_service_validation` | Después del aprovisionamiento, p6 lee la instancia creada y solo valida correctamente cuando está running y conserva las asociaciones de red esperadas.; Los casos de instancia inexistente, instancia detenida o asociación de red distinta producen una validación fallida y observable.; La evidencia de la corrida e2e identifica la configuración ejecutada y el resultado de cada caso de aceptación. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

Fases retiradas de este reto: f1 — owner-incomplete.

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (25)

- `versions.tf`
- `providers.tf`
- `variables.tf`
- `modules/identity/outputs.tf`
- `modules/network/vpc/variables.tf`
- `modules/network/vpc/vpc.tf`
- `modules/network/vpc/outputs.tf`
- `modules/network/service/subnet.tf`
- `modules/network/service/security_group.tf`
- `modules/identity/caller_identity.tf`
- `tests/acceptance/f2.tftest.hcl`
- `tests/acceptance/f3.tftest.hcl`
- `modules/network/service/variables.tf`
- `modules/network/service/outputs.tf`
- `modules/compute/variables.tf`
- `modules/compute/instance.tf`
- `modules/compute/outputs.tf`
- `modules/validation/variables.tf`
- `modules/validation/instance_validation.tf`
- `modules/validation/outputs.tf`
- `.terraform-version`
- `environments/test/terraform.tfvars`
- `main.tf`
- `ami.tf`
- `outputs.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `.` (ausente)
- `.github/workflows` (ausente)
- `environments/test` (presente)
- `modules/identity` (presente)
- `modules/network/vpc` (presente)
- `modules/network/service` (presente)
- `modules/compute` (presente)
- `modules/validation` (presente)
- `scripts` (ausente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform -chdir=modules/network/service init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/validation validate && terraform -chdir=modules/network/service validate && terraform -chdir=modules/network/vpc validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **Módulos atómicos por responsabilidad, composición raíz para el entorno de pruebas y validación posterior de solo lectura. Identidad, VPC, red del servicio, cómputo y validación se aíslan en módulos; el arranque no declara recursos administrados de red o cómputo.**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform (corrida e2e c2-1)
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
