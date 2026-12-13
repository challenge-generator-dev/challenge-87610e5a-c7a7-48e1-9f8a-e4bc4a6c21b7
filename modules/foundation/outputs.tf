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