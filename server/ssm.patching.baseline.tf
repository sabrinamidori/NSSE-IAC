resource "aws_ssm_patch_baseline" "this" {
  name                                   = var.debian_patch_baseline.name
  description                            = var.debian_patch_baseline.description
  approved_patches_enable_non_security   = var.debian_patch_baseline.approved_patches_enable_non_security
  operating_system                       = var.debian_patch_baseline.operating_system
  # approved_patches = ["KB123456", "KB456789"] # nao vmos deixar nada hardcoded
  # rejected_patches = ["KB987654"] # nao vmos deixar nada hardcoded

#O primeiro parâmetro pra deixar pronto é a questão de aprovação de patches somente de segurança
  dynamic "approval_rule" {
    for_each = var.debian_patch_baseline.approval_rules
    content {
      approve_after_days = approval_rule.value.approve_after_days
      compliance_level   = approval_rule.value.compliance_level

      dynamic "patch_filter" {
        for_each = approval_rule.value.patch_filter
        content {
          key    = upper(tostring(patch_filter.key))
          values = patch_filter.value
        }
      }
    }
  }

/*
  approval_rule {
    approve_after_days = 0 #aplicar nahora
    compliance_level   = "CRITICAL"
# Product, CLASSIFICATION e MSRC_SEVERITY é para o windows, basta ver no console AWS/ Patch baseline
# parao debian são os abaixo
    patch_filter {
      key    = "PRODUCT"
      values = ["Debian12"]
    }

    patch_filter {
      key    = "SECTION"
      values = ["*"]
    }

    patch_filter {
      key    = "PRIORITY"
      values = ["Required", "Important"]
    }
  }

  approval_rule {
    approve_after_days = 0 #aplicar nahora
    compliance_level   = "INFORMATIONAL"
    
    patch_filter {
      key    = "PRODUCT"
      values = ["Debian12"]
    }

    patch_filter {
      key    = "SECTION"
      values = ["*"]
    }

    patch_filter {
      key    = "PRIORITY"
      values = ["Standard"]
    }
  }*/
}