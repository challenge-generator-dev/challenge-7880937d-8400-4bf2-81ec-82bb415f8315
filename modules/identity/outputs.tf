# Salidas de solo lectura de la identidad con la que el proveedor se autentico.
# No se persiste ninguna credencial: los valores provienen de STS en cada plan.

output "account_id" {
  description = "Identificador de la cuenta de AWS que recibe el despliegue. Se expone para auditoria y composicion, nunca se solicita como entrada."
  value       = data.aws_caller_identity.current.account_id
}

output "arn" {
  description = "ARN completo del principal IAM o rol asumido que Terraform utiliza para operar."
  value       = data.aws_caller_identity.current.arn
}

output "user_id" {
  description = "Identificador unico del principal devuelto por STS, util para correlacionar el despliegue con los registros de auditoria."
  value       = data.aws_caller_identity.current.user_id
}