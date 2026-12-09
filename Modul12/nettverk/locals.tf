locals {
  name_prefix = "${var.kortnavn}-${var.project}"

  common_tags = {
    owner      = var.kortnavn
    course     = "iac"
    module     = "modul8"
    managed_by = "pipeline"
  }
}
