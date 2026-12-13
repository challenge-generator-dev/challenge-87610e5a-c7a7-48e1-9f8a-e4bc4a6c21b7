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