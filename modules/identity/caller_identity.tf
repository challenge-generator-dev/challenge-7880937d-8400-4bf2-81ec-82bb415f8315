# Identidad real de la cuenta con la que Terraform opera en cada plan.
#
# Es una fuente de datos de solo lectura: no declara recursos administrados,
# no recibe credenciales y no fija account_id, arn ni user_id. El AWS Provider
# resuelve la cadena estandar (AWS_PROFILE, rol o variables de entorno) y
# consulta STS GetCallerIdentity; si STS responde AuthFailure o AccessDenied,
# el error se propaga y no existe una identidad de respaldo en el codigo.
data "aws_caller_identity" "current" {}