# Aprovisionamiento de infraestructura con Terraform

El objetivo es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform en AWS. La infraestructura debe ser versionada y desplegada en un entorno de pruebas.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL (HashiCorp Configuration Language)
- **Framework:** Terraform con módulos componibles y AWS Provider
- **Version:** Terraform 1.9.8; hashicorp/aws ~> 5.0

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform -chdir=modules/network/service init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/validation validate && terraform -chdir=modules/network/service validate && terraform -chdir=modules/network/vpc validate` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform -chdir=modules/network/service init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/validation validate && terraform -chdir=modules/network/service validate && terraform -chdir=modules/network/vpc validate`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 2: Definición de la infraestructura

**Objetivo:** Definir la red y el computo necesarios para el servicio de notificaciones.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Crear los recursos de red necesarios (VPC, subredes, grupos de seguridad).
- Definir los recursos de computo (instancias EC2) para el servicio de notificaciones.

**Entregable:** Archivo de configuración de Terraform con la red y el computo definidos.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de módulos de Terraform para reutilizar configuraciones.
- Prácticas recomendadas para la configuración de redes en AWS.

</details>

### Fase 3: Despliegue y validación

**Objetivo:** Desplegar la infraestructura definida y validar su funcionamiento.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Conserva como entregable las piezas p2 a p6; un apply manual o una captura de consola no sustituyen la prueba de aceptación.
- Ejecuta p6 con el identificador de instancia producido por el despliegue y exige estado running y coincidencia con la subred y el grupo de seguridad definidos.
- Haz fallar la validación ante una instancia inexistente, detenida o asociada a una red distinta, y registra el resultado de la corrida en una cuenta de pruebas.

**Entregable:** Configuración versionada y evidencia de una corrida e2e que aprovisiona la infraestructura y utiliza data.aws_instance.notification_service_validation para comprobar el estado y la red de la instancia.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de comandos de Terraform para aplicar y destruir la infraestructura.
- Herramientas de AWS para monitorear y depurar la infraestructura.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y cómo se usa para aprovisionar infraestructura en AWS?
- **paraQueSirve**: ¿Para qué sirve versionar la infraestructura con Terraform?
- **comoSeUsa**: ¿Cómo se configura Terraform para trabajar con AWS?

## Criterios de Evaluacion

- Configuración correcta del proveedor de AWS en Terraform.
- Definición adecuada de la red y el computo para el servicio de notificaciones.
- Despliegue exitoso de la infraestructura y validación de su funcionamiento.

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

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

Ejecuta este comando; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar codigo:

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform -chdir=modules/network/service init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/validation validate && terraform -chdir=modules/network/service validate && terraform -chdir=modules/network/vpc validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
