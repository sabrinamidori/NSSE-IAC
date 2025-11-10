# Additional policy for terraform-role to allow PassRole for SNS
# This allows Terraform to assign the SnsTopicRole to SNS topics

data "aws_iam_role" "terraform_role" {
  name = "terraform-role"
}

resource "aws_iam_role_policy" "terraform_passrole_sns" {
  name = "PassRoleSNSPolicy"
  role = data.aws_iam_role.terraform_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = "iam:PassRole"
        Resource = aws_iam_role.sns_topic_role.arn
        Condition = {
          StringEquals = {
            "iam:PassedToService" = "sns.amazonaws.com"
          }
        }
      }
    ]
  })
}
