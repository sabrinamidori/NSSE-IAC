resource "aws_ssm_association" "debian_production" {
  name = var.debian_production_association.name
  # agora fazer a configuração de recorrencia 5'30" mod 4 aula 20 - https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_association#create-an-association-with-a-specific-schedule
  schedule_expression = var.debian_production_association.schedule_expression
  association_name = var.debian_production_association.association_name
  max_concurrency = var.debian_production_association.max_concurrency
  max_errors = var.debian_production_association.max_errors

  targets { # onde quero rodar esse documento. Quero rodar utilizando o Patch Group que criei nas tags das instâncias EC2,então podes utilizar tags
    key    = var.debian_production_association.targets.key # "tag:PatchGroup"
    values = [var.patch_group]
  }

  parameters = { # vai no run patchbaseline do console AWS e vê quais são os parâmetros que ele aceita ao executar o documento
    Operation = var.debian_production_association.parameters.Operation
    RebootOption = var.debian_production_association.parameters.RebootOption

  } 

  output_location {
    s3_bucket_name = aws_s3_bucket.logs.bucket
    s3_key_prefix = var.debian_production_association.output_location.s3_key_prefix
  }
}