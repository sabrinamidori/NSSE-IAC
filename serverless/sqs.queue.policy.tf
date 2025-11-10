# data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "sqs_policy" {
  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["986647115127"] #[data.aws_caller_identity.current.account_id]//
    }

    principals {
      type        = "Service"
      identifiers = ["sns.amazonaws.com"] #adicionando o serviço do sns para permitir que ele envie mensagens SNS para a fila
    }

    actions   = ["sqs:*"]
    resources = ["*"] # não vamos fazer o controle no nível da policy, no caso da fila, controlamos isso aí às policies que estão atreladas à fila.
  }
}
